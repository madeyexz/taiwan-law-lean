import TaiwanLaw.Tax.Scan
open Lean TaiwanLaw.Tax

structure Instrument where
  code : String
  name : String
  statute : Bool
  core : Bool
  articles : Array ((Nat × Nat) × String)
  «pending» : Array (Nat × Nat)
  deriving FromJson

def target? (allNames : Std.HashSet String) (titles : Std.HashMap String Instrument)
    (src : Instrument) (before : String) : Option (String × Instrument) := Id.run do
  for n in [:before.length] do
    let title := (before.drop n).toString
    if allNames.contains title then return titles[title]?.map (title, ·)
  let tail := before.takeEnd 3
  let parent := src.name.dropEnd 4 |>.toString
  for alias in ["本法", "本條例"] do
    if tail.endsWith alias then
      if src.statute then return some (alias, src)
      if src.name.endsWith "施行細則" then return titles[parent]?.map (alias, ·)
      return none
  for alias in ["本辦法", "本細則", "本規則", "本標準", "本準則"] do
    if tail.endsWith alias && src.name.endsWith (alias.drop 1).toString then return some (alias, src)
  return none

open TaiwanLaw (Text)
open TaiwanLaw.Statutes

structure Edition where
  code : String
  date : String
  structured : Bool
  articles : Array (Key × String)
  deriving FromJson

def asText (s : String) : Text := s.toList.map Char.toNat
def asString (s : Text) := String.ofList (s.map Char.ofNat)

/-- Look for an old clause now found only outside the referenced location. A later
    source may already cite the new numbering, so this is not a finding by itself. -/
def moved? (old : Edition) (now : Instrument) (c : Citation) (lines : List Text) : Option (Key × String) := Id.run do
  let some (_, body) := old.articles.find? (·.1 == (c.n,c.k)) | return none
  let prev := parse ((body.splitOn "\n").map asText)
  let curr := parse lines
  if prev.table || curr.table then return none
  let prior := if old.structured then selected c prev else [asText body]
  let here := if old.structured then selected c curr else curr.nodes
  if prior == here then return none
  -- Sample the opening node, not every child of a long list.
  let some node := prior.head? | return none
  let mut windows := #[]
  for i in [:min 90 (node.length - 11)] do
    let w := (node.drop i).take 12
    if here.any (TaiwanLaw.isInfix w) then return none
    windows := windows.push (asString w)
  for w in windows do
    let some (key,_) := now.articles.find? (fun (_,s) => s.contains w) | continue
    return some (key,w)
  return none

/-- Bind 本法 and 本條例 independently, only when the first article declares them. -/
def declared (names : Std.HashSet String) (titles : Std.HashMap String Instrument)
    (law : Instrument) : List (String × Instrument) := Id.run do
  let some ((1,0), first) := law.articles[0]? | return []
  let mut aliases := []
  for alias in ["本法", "本條例"] do
    for mark in ["（以下簡稱" ++ alias ++ "）", "（以下稱" ++ alias ++ "）"] do
      let [before, _] := first.splitOn mark | continue
      let some (name,t) := target? names titles law before | continue
      if !t.statute then continue
      aliases := (name ++ mark,t) :: (alias,t) :: aliases
  return aliases

/-- A limited, explicitly provisional reading of unqualified local references. -/
def localRef (before : String) : Bool :=
  before.isEmpty || ["依", "違反", "適用", "準用", "依照", "依據", "按", "符合", "，", "。", "；", "\n"].any (before.endsWith ·)

/-- Look for an earlier rate still embedded in a procedure or definition. Require
    the base and the rate on the same line, so e.g. a late filing penalty is not a match. -/
def oldRate (line : String) : Bool :=
  !line.contains "加徵百分之五營利事業所得稅" &&
    (line.contains "加徵百分之十營利事業所得稅" || line.contains "未分配盈餘按百分之十") &&
    line.contains "盈餘"

def mixedConditions (line : String) : Bool :=
  line.contains "免予處罰" && ((line.splitOn "且").drop 1).any (·.contains "，或")

def contentCheck (c : Citation) (lines : List Text) (after : String) (authority : Bool) : Option (String × String) := Id.run do
  let proviso := after.startsWith "但書" || after.startsWith "之但書"
  let intro := ["所稱之", "所稱", "所定之", "所定", "規定之", "規定", "之"].find? (after.startsWith ·)
  if !authority && !proviso && intro.isNone && c.item.isNone then return none
  let p := parse lines
  if p.table then return none
  let parts := selected c p
  if parts.isEmpty then return none
  let here := parts.map asString
  let has := fun (s : String) => here.any (·.contains s)
  if c.item.isSome && here.all (fun s => s.endsWith "（刪除）" || s.endsWith "(刪除)") then
    return some ("emptyItem", "刪除")
  if proviso && !has "但" then return some ("proviso", "但")
  if authority && !["定之", "訂定", "定其", "規定之", "訂之", "訂立", "擬訂", "訂有", "訂頒"].any has then
    return some ("authority", "定之")
  let some lead := intro | return none
  let term := (((after.drop lead.length).dropWhile (· == '「')).takeWhile
    (fun ch : Char => !"、，。；：」\n（第".contains ch)).toString
  if term.length < 2 || has term then return none
  let all := p.nodes.map asString
  if c.item.isSome && p.paras.any (fun q => (asString (flat q.text)).contains (term.take 4).toString) then return none
  for offset in [:min 24 term.length] do
    let size := min 24 term.length - offset
    if size < (if lead.startsWith "所稱" then 2 else 4) then break
    let word := (term.take size).toString
    if has word then break
    if all.any (·.contains word) then return some ("shift", word)
  if lead.startsWith "所稱" && !has (term.take 2).toString then return some ("term", term)
  return none

/-- Search for strict bounds on the same quantity. A match need not describe the same subject. -/
def strictPairs (body : String) : List (String × String) := Id.run do
  if !body.contains "超過" then return []
  let mut pairs := []
  for word in ["未達", "未滿", "不及"] do
    for rest in (body.splitOn word).drop 1 do
      let num := (rest.takeWhile (fun c : Char => "一二三四五六七八九十百千萬億零○點兩".contains c)).toString
      if num.isEmpty then continue
      let some unit := ["年","個月","月","日","元","人","倍","成","公尺","噸","歲","件","次","小時","公斤","公分"].find?
        (fun u => (rest.drop num.length).startsWith u) | continue
      let hi := "超過" ++ num ++ unit
      if ((body.replace ("不" ++ hi) "").contains hi) then pairs := (word ++ num ++ unit, hi) :: pairs
  return pairs.eraseDups

def main : IO Unit := do
  unless strictPairs "不及三年，或超過三年" == [("不及三年", "超過三年")] &&
      (strictPairs "未滿二年，不超過二年，超過二日").isEmpty do
    throw (IO.userError "Strict-bound check failed")
  unless oldRate "未分配盈餘加徵百分之十營利事業所得稅" &&
      !oldRate "未分配盈餘申報另徵百分之十滯報金" &&
      mixedConditions "甲，且乙，或丙，免予處罰" && !mixedConditions "甲，或乙，且丙，免予處罰" do
    throw (IO.userError "Rate or connective check failed")
  let stdin ← IO.getStdin
  let mut laws : Array Instrument := #[]
  let mut titles := ∅
  let mut names : Std.HashSet String := ∅
  repeat
    let line ← stdin.getLine
    if line.startsWith "[" then
      let allNames : List String ← IO.ofExcept (Json.parse line >>= fromJson?)
      names := .ofList allNames
      break
    let law : Instrument ← IO.ofExcept (Json.parse line >>= fromJson?)
    laws := laws.push law
    titles := Std.HashMap.insert titles law.name law
  let retired : List (String × String) ← IO.ofExcept (Json.parse (← stdin.getLine) >>= fromJson?)
  let mut history : Std.HashMap String Edition := ∅
  repeat
    let line ← stdin.getLine
    if line.isEmpty then break
    let old : Edition ← IO.ofExcept (Json.parse line >>= fromJson?)
    history := history.insert old.code old
  let mut byStart : Std.HashMap String (List (String × String)) := ∅
  for (name, code) in retired do
    let start := (name.take 3).toString
    byStart := byStart.insert start ((name,code) :: byStart.getD start [])
  for law in laws do
    let mut checked := 0
    let mut extra := 0
    let mut lint := #[]
    let mut revisions := #[]
    let mut patterns := #[]
    let aliases := declared names titles law
    let mut hits := #[]
    let mut words := #[]
    for ((n, k), body) in law.articles do
      let flag := fun (kind a b : String) => Json.mkObj [("source",toJson (n,k)), ("kind",toJson kind),
        ("a",toJson a), ("b",toJson b)]
      if body.contains "百分之十" || body.contains "免予處罰" then
        for line in body.splitOn "\n" do
          if oldRate line then patterns := patterns.push (flag "oldRate" line "")
          if mixedConditions line then patterns := patterns.push (flag "connectives" line "")
      if law.core then
        for (lo, hi) in strictPairs body do words := words.push (flag "bounds" lo hi)
        for (lo, hi) in [("為負數", "為正數"), ("小於", "大於")] do
          if body.contains lo && body.contains hi then words := words.push (flag "compare" lo hi)
        for verb in ["依", "準用", "適用", "違反"] do
          for unit in ["條", "項", "款", "目"] do
            let fragment := verb ++ unit ++ "規定"
            if body.contains fragment then words := words.push (flag "missing" fragment "")
      for pos in body.positions do
        if law.core then
          let tail := body.sliceFrom pos
          for (name,code) in byStart.getD (tail.take 3).toString [] do
            if tail.startsWith name then words := words.push (flag "retired" name code)
        if pos.val.get pos.property != '第' then continue
        let start := asText ((body.sliceFrom pos).take 96).toString
        let some (first,rest) := readWithRest start | continue
        let before := ((body.sliceTo pos).takeEnd 80).toString
        let direct := target? names titles law before
        let binding := aliases.find? (fun (s,_) => before.endsWith s)
        let some (alias, t) := direct <|> binding <|> (if localRef before then some ("",law) else none) | continue
        for c in citations start do
          if t.«pending».contains (c.n, c.k) then continue
          if direct.isSome then checked := checked + 1 else extra := extra + 1
          let target := t.articles.find? (fun ((i,j),_) => i == c.n && j == c.k)
          let lines := ((target.map Prod.snd).getD "").splitOn "\n" |>.map asText
          let structural := if target.isNone then some "absent" else problem c lines
          if let some old := history[t.code]? then
            if let some (key,word) := moved? old t c lines then
              revisions := revisions.push (Json.mkObj [("source",toJson (n,k)), ("alias",toJson alias),
                ("target",toJson t.code), ("citation",toJson c), ("date",toJson old.date),
                ("found",toJson key), ("word",toJson word), ("quote",toJson (alias ++ asString start))])
          let basis := !law.statute && n == 1 && k == 0 && t.statute && body.contains "訂定"
          let issue := match structural with
            | some r => some (r, "")
            | none => contentCheck c lines (if c == first then asString rest else "") basis
          let some (reason, word) := issue | continue
          let quote := ((body.sliceTo pos).takeEnd (alias.length + 27)).toString ++
            ((body.sliceFrom pos).take 96).toString
          let hit := Json.mkObj [("source", toJson (n,k)), ("alias", toJson alias),
            ("target", toJson t.code), ("citation", toJson c), ("reason", toJson reason),
            ("quote", toJson quote), ("word", toJson word)]
          if direct.isSome && structural.isSome then hits := hits.push hit else lint := lint.push hit
    IO.println (Json.mkObj [("code",toJson law.code), ("checked",toJson checked), ("hits",toJson hits),
      ("extra",toJson extra), ("lint",toJson lint), ("revisions",toJson revisions),
      ("patterns",toJson patterns), ("words",toJson words.toList.eraseDups)]).compress
