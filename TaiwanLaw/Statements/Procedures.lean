import TaiwanLaw.Rules

/-! # Procedures: properties of every day and every vote

The statements in the other files read the text on one date. These quantify: over every date,
every vote count, or every combination of vacancies. -/

namespace TaiwanLaw.Statements
open TaiwanLaw

/-! ## The rules are tied to the text -/

/-- Every quote a rule rests on is in the text in force in its regime, and no rule cites a
suspended article of the 1947 text. -/
theorem rules_cite_text_in_force : ∀ r ∈ Regime.all, (sourcesOf r).all (·.holds r) := by check

/-- Every paragraph of the Temporary Provisions or Additional Articles in force that mentions
consent (同意任命), recall (罷免案), impeachment (彈劾案), amendment (修正案), or vacancy (缺位)
is cited by some rule, so the rules skip no such paragraph. -/
theorem rules_cover_text : ∀ r ∈ Regime.all, uncovered r = [] := by check

/-- Each regime is the one in force on its first day, and every version of the Temporary
Provisions and the Additional Articles has a regime. -/
theorem regimes_match_text :
    (Regime.all.all fun r => regimeOn r.start == r) ∧
    (temporaryVersions ++ additionalVersions).all (fun i => (Regime.ofId i.id).id == i.id) := by check

/-! ## Every day has exactly one text in force -/

/-- On no day are the Temporary Provisions and the Additional Articles both in force. -/
theorem no_day_with_both : ∀ d : Date, temporaryOn d = none ∨ additionalOn d = none := no_overlap

/-- From 10 May 1948 to 30 April 1991, the Temporary Provisions are in force on every day. -/
theorem temporary_every_day : ∀ d : Date, d1948 ≤ d → d < d1991 → temporaryOn d ≠ none :=
  fun _ h1 h2 => temporary_1948_1991 h1 h2

/-- From 1 May 1991, some version of the Additional Articles is in force on every day. -/
theorem additional_every_day : ∀ d : Date, d1991 ≤ d → additionalOn d ≠ none :=
  fun _ h => additional_from_1991 h

/-- From 10 June 2005, the 2005 text is in force on every day. -/
theorem aa2005_every_day : ∀ d : Date, d2005 ≤ d → regimeOn d = .aa2005 :=
  fun _ h => regimeOn_from_2005 h

/-! ## Every body named can act -/

/-- On every day, every body that a procedure names exists. An ad hoc National Assembly (2000-2005)
is named only in the proceedings that convene it: amendment and impeachment. -/
theorem bodies_can_act : ∀ d : Date,
    Proc.all.all fun p => (stepsOf (regimeOn d) p).all fun s => canAct (regimeOn d) p s.body := by
  for_every_regime

/-- On every day, nominees are confirmed by a standing body, never an ad hoc one. This is why the
2000 amendment, which made the National Assembly ad hoc, moved consent to the Legislative Yuan. -/
theorem consent_by_standing_body : ∀ d : Date,
    (stepsOf (regimeOn d) .consent).all fun s => s.body.presence (regimeOn d) == .standing := by
  for_every_regime

/-- The National Assembly is ad hoc only under the 2000 text. -/
theorem na_ad_hoc_only_2000 :
    Regime.all.filter (fun r => Body.presence r .nationalAssembly == .adHoc) = [.aa2000, .aa2003] := by check

/-- From 10 June 2005, no procedure names the National Assembly. -/
theorem no_na_since_2005 : ∀ d : Date, d2005 ≤ d →
    Proc.all.all fun p => (stepsOf (regimeOn d) p).all (·.body != .nationalAssembly) := by
  intro d h; rw [regimeOn_from_2005 h]; check

/-- On every day, every vote can pass: if every member proposes, attends, and votes yes, every
quota is met. No procedure has a threshold that cannot be reached. -/
theorem every_vote_can_pass : ∀ d : Date, ∀ p ∈ Proc.all, ∀ s ∈ stepsOf (regimeOn d) p,
    ∀ n : Nat, 0 < n → s.passes (Tally.unanimous n) = true := by
  intro d p hp s hs n hn
  have h : ∀ r ∈ Regime.all, ∀ p ∈ Proc.all, ∀ s ∈ stepsOf r p, s.quotas.all (·.proper) = true := by check
  exact s.passes_unanimous (h _ (Regime.mem_all _) p hp s hs) hn

/-! ## Amendment -/

/-- On every day there is a way to amend the constitution. -/
theorem amendment_every_day : ∀ d : Date, (amendmentRoutes (regimeOn d)).isEmpty = false := by
  for_every_regime

/-- Two ways to amend (Article 174) until the 2000 text, one after. -/
theorem amendment_route_counts :
    Regime.all.map (fun r => (amendmentRoutes r).length) = [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1] := by check

/-- Article 174(1): an amendment by the National Assembly needs yes votes from at least half
of all delegates (two thirds present, three quarters of those). -/
theorem na_amend_half : ∀ t : Tally, (naAmend []).passes t = true → t.total ≤ 2 * t.yes := by
  intro t h; simp [Step.passes, naAmend, checkQuota, Quota.ok] at h; omega

/-- Since 2005: the Legislative Yuan's proposal needs yes votes from at least 9/16 of all
legislators (three quarters present, three quarters of those). -/
theorem ly_amend_nine_sixteenths : ∀ t : Tally, lyPropose2005.passes t = true → 9 * t.total ≤ 16 * t.yes := by
  intro t h; simp [Step.passes, lyPropose2005, checkQuota, Quota.ok] at h; omega

/-- From 10 June 2005, on every day the only way to amend is a Legislative Yuan proposal
followed by a referendum. -/
theorem amendment_since_2005 : ∀ d : Date, d2005 ≤ d →
    amendmentRoutes (regimeOn d) = [[lyPropose2005, referendum2005]] := by
  intro d h; rw [regimeOn_from_2005 h]; rfl

/-- Since 2005, an amendment passes only if yes votes exceed half of all electors, so at least
half of all electors must vote. -/
theorem referendum_half_of_electors : ∀ t : Tally, referendum2005.passes t = true → t.total < 2 * t.yes := by
  intro t h; simp [Step.passes, referendum2005, checkQuota, Quota.ok] at h; omega

/-! ## Impeachment of the president -/

/-- On every day, the body that starts an impeachment is not the body that decides it. -/
theorem impeach_two_bodies : ∀ d : Date,
    (impeachmentRoute (regimeOn d)).head?.map (·.body) ≠ (impeachmentRoute (regimeOn d)).getLast?.map (·.body) := by
  for_every_regime

/-- Who starts an impeachment: the Control Yuan until 1997, then the Legislative Yuan. -/
theorem impeach_initiators :
    Regime.all.map (fun r => (impeachmentRoute r).head?.map (·.body)) =
      [some .controlYuan, some .controlYuan, some .controlYuan, some .controlYuan, some .controlYuan,
       some .controlYuan, some .controlYuan, some .controlYuan, some .controlYuan, some .controlYuan,
       some .legislativeYuan, some .legislativeYuan, some .legislativeYuan, some .legislativeYuan,
       some .legislativeYuan] := by check

/-- The 1997 text, and the void 1999 text, allow impeachment only for insurrection or treason.
Under them, no other misconduct can lead to impeachment. -/
theorem impeach_treason_only :
    Regime.all.filter (fun r => impeachmentGrounds r == .treasonOnly) = [.aa1997, .aa1999] := by check

/-- From 10 June 2005, on every day the Constitutional Court decides impeachments. -/
theorem impeach_court_since_2005 : ∀ d : Date, d2005 ≤ d →
    (impeachmentRoute (regimeOn d)).getLast?.map (·.body) = some .constitutionalCourt := by
  intro d h; rw [regimeOn_from_2005 h]; check

/-- From 1997, starting an impeachment needs yes votes from two thirds of all legislators. -/
theorem ly_impeach_two_thirds : ∀ q : Text, ∀ t : Tally, (lyImpeach q).passes t = true → 2 * t.total ≤ 3 * t.yes := by
  intro q t h; simp [Step.passes, lyImpeach, checkQuota, Quota.ok] at h; omega

/-! ## Recall of the president -/

/-- From 1994 a recall ends in a vote of the people. -/
theorem recall_by_people :
    Regime.all.filter (fun r => (recallRoute r).getLast?.map (·.body) == some .electorate) =
      [.aa1994, .aa1997, .aa1999, .aa2000, .aa2003, .aa2005] := by check

/-- A recall vote passes only if more than half of all electors cast a ballot. -/
theorem recall_turnout : ∀ t : Tally, recallVote.passes t = true → t.total < 2 * t.present := by
  intro t h; simp [Step.passes, recallVote, checkQuota, Quota.ok] at h; omega

/-- If every ballot is valid, a recall needs yes votes from more than a quarter of all electors. -/
theorem recall_quarter_if_all_valid : ∀ t : Tally, t.valid = t.present → recallVote.passes t = true →
    t.total < 4 * t.yes := by
  intro t hv h; simp [Step.passes, recallVote, checkQuota, Quota.ok] at h; omega

/-- The text sets no floor on yes votes when ballots are invalid: with 100 electors, 51 ballots
and 50 of them invalid, 1 yes vote recalls the president. An amendment cannot pass this way. -/
theorem recall_no_floor :
    (Tally.sane ⟨100, 0, 51, 1, 1⟩ ∧ recallVote.passes ⟨100, 0, 51, 1, 1⟩) ∧
    referendum2005.passes ⟨100, 0, 51, 1, 1⟩ = false := by check

/-! ## Confirmation of nominees -/

/-- Who confirms justices: the Control Yuan, the National Assembly from 1 February 1993, the
Legislative Yuan from the 2000 text. -/
theorem justice_consent_bodies :
    Regime.all.map (fun r => (consent r .judicial).map (·.body)) =
      [some .controlYuan, some .controlYuan, some .controlYuan, some .controlYuan, some .controlYuan,
       some .controlYuan, some .controlYuan, some .controlYuan, some .nationalAssembly,
       some .nationalAssembly, some .nationalAssembly, some .nationalAssembly, some .legislativeYuan,
       some .legislativeYuan, some .legislativeYuan] := by check

/-- Read literally, the 1997 and 2000 texts leave no body that can confirm a justice until 2003. -/
theorem justice_literal_gap :
    Regime.all.filter (fun r => (justiceConsentLiteral r).isNone) = [.aa1997, .aa1999, .aa2000] := by check

/-- The premier needs the Legislative Yuan's consent until 1997 and no consent after. -/
theorem premier_consent :
    Regime.all.filter (fun r => (consent r .premier).isNone) = [.aa1997, .aa1999, .aa2000, .aa2003, .aa2005] := by check

/-- On every day, the Control Yuan never confirms its own members. -/
theorem control_not_self_confirmed : ∀ d : Date,
    ((consent (regimeOn d) .control).map (·.body) != some .controlYuan) = true := by
  for_every_regime

/-! ## Vacancy and inability -/

/-- Until 1992 the text has no rule for filling a vacant vice presidency. -/
theorem vp_vacancy_no_rule_before_1992 :
    Regime.all.filter (fun r => (vpFill r).isNone) =
      [.c1947, .tp1948, .tp1960, .tp1966a, .tp1966b, .tp1972, .aa1991] := by check

/-- Situations in which the text names nobody to exercise the president's powers. -/
theorem acting_literal_gaps :
    Situation.all.filter (fun s => acting false s == none) =
      [⟨.unable, .unable, .unable⟩, ⟨.unable, .unable, .vacant⟩, ⟨.unable, .vacant, .serving⟩,
       ⟨.unable, .vacant, .unable⟩, ⟨.unable, .vacant, .vacant⟩, ⟨.vacant, .unable, .serving⟩,
       ⟨.vacant, .unable, .unable⟩, ⟨.vacant, .unable, .vacant⟩, ⟨.vacant, .vacant, .unable⟩,
       ⟨.vacant, .vacant, .vacant⟩] := by check

/-- Even if the vice premier steps in for a vacant premier, eight situations name nobody. -/
theorem acting_chain_gaps : (Situation.all.filter (fun s => acting true s == none)).length = 8 := by check

/-- If the president cannot act and the vice presidency is vacant, the text names nobody, whoever
holds the premiership: Article 49 covers a vacant presidency and two holders unable to act, but
not one unable and one vacant. -/
theorem unable_and_vacant_gap : ∀ p : Holder, acting true ⟨.unable, .vacant, p⟩ = none := by
  intro p; cases p <;> rfl

/-- If the president dies or resigns while the vice president cannot act, the vice president
succeeds and the same gap follows. -/
theorem vacant_and_unable_gap : ∀ p : Holder, acting true ⟨.vacant, .unable, p⟩ = none := by
  intro p; cases p <;> rfl

/-- From 1994 the people elect a new president when both offices are vacant, and Article 51 still
limits the premier's acting to three months. The text sets no other deadline for that election. -/
theorem by_election_three_months : ∀ d : Date, d2005 ≤ d →
    (byElection (regimeOn d)).body = .electorate ∧ statusOn d 51 = .original := by
  intro d h; rw [regimeOn_from_2005 h, statusOn_from_2005 h]; check

theorem by_election_bodies :
    Regime.all.filter (fun r => (byElection r).body == .electorate) =
      [.aa1994, .aa1997, .aa1999, .aa2000, .aa2003, .aa2005] := by check

/-! ## References to the National Assembly after 2005 -/

/-- From 10 June 2005, on every day, five articles in force still mention the National Assembly. -/
theorem na_mentioned_since_2005 : ∀ d : Date, d2005 ≤ d →
    (List.range' 1 175).filter (fun n => statusOn d n != .suspended && originalSays n zh!"國民大會") =
      [4, 49, 100, 174, 175] := by
  intro d h
  have : (fun n => statusOn d n != .suspended && originalSays n zh!"國民大會") =
      (fun n => statusOn d2005 n != .suspended && originalSays n zh!"國民大會") := by
    funext n; rw [statusOn_from_2005 h]
  rw [this]; check

/-- Four of them are overridden by an Additional Article. Article 175, on preparing the
constitution's entry into force, is the only one no later text touches. -/
theorem only_175_untouched :
    [4, 49, 100, 174, 175].filter (fun n => statusOn d2005 n == .original) = [175] := by check

end TaiwanLaw.Statements
