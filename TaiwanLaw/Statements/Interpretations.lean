import TaiwanLaw.InterpretationData

/-!
# Statements about the interpretations

The first part is about all 813 holdings: the articles of the constitution that they name, read
by Lean from the text (`citations_from_holdings` in `InterpretationData.lean`). The second part is about the four interpretations that are rules
(No. 85, 419, 470, 541) and holds for every day, every assembly, or every combination of vacancies.
-/

set_option maxRecDepth 100000

namespace TaiwanLaw

/-! ## What the holdings cite -/

/-- Lean stores the holdings of 813 interpretations, No. 1 to No. 813 in order. -/
theorem interpretations_complete : interpretations.map (·.no) = List.range' 1 813 := by check

/-- The interpretations are in the order of their dates: 6 January 1949 to 24 December 2021. -/
theorem interpretations_in_date_order :
    ((interpretations.zip (interpretations.drop 1)).all fun (a, b) => decide (a.date ≤ b.date)) = true ∧
    (interpretations.head?.map (·.date), interpretations.getLast?.map (·.date)) =
      (some ⟨1949, 1, 6⟩, some ⟨2021, 12, 24⟩) := by check

/-- Every article that a holding names exists: an article 1 to 175 of the 1947 text, or an article
of a version of the Additional Articles promulgated on or before the day of the interpretation. -/
theorem citations_exist : failing Cite.isReal citations = [] := by check

/-- 385 of the 813 holdings name an article of the constitution, 754 times in all. -/
theorem citation_counts :
    ((citations.filter fun (_, _, cs) => !cs.isEmpty).length, (citations.map fun (_, _, cs) => cs.length).sum) =
      (385, 754) := by check

/-- One holding names an article of the 1947 text that an instrument in force suspends on that
day. No. 589 (28 January 2005) cites Article 93 for the six-year term of the members of the
Control Yuan. Additional Article 7 in force on that day gives the same term itself, and says that
Articles 91 to 93 stop applying. -/
theorem citation_of_suspended_article :
    failing (fun d c => match c with | .original _ => c.inForce d | .additional _ => true) citations = [589] ∧
    citations.lookup 589 = some (⟨2005, 1, 28⟩, [.additional 7, .original 93, .additional 7]) ∧
    statusOn ⟨2005, 1, 28⟩ 93 = .suspended ∧
    additionalSays ⟨2005, 1, 28⟩ 7 zh!"憲法第九十一條至第九十三條之規定停止適用" = true := by check

/-- Two holdings name an article of the Additional Articles that is not in the version in force
on that day. No. 470 applies Article 4 of the 1994 text, which the 1997 text replaced. No. 481 is
about a law made under Article 17 of the 1992 text. -/
theorem citations_of_replaced_versions :
    failing (fun d c => match c with | .additional _ => c.inForce d | .original _ => true) citations =
      [470, 481] := by check

/-- The interpretations whose holding names the articles of the five procedures: the powers of the
National Assembly (27, 30), succession (49, 51), the premier (55), the justices (79), impeachment
(100) and amendment (174). -/
theorem citations_of_procedure_articles :
    [27, 30, 49, 51, 55, 79, 100, 174].map (fun n => (n, citing (.original n) citations)) =
      [(27, [15, 499]), (30, [29]), (49, []), (51, []), (55, [387]), (79, [371, 470, 541]), (100, [15]),
       (174, [381, 499])] := by check

/-! ## The rules quote the holdings -/

/-- The five interpretations that are rules have the dates that the rules use. -/
theorem rule_dates :
    [85, 419, 470, 499, 541].map (fun n => (interpretations.find? (·.no == n)).map (·.date)) =
      [some d85, some d419, some d470, some d499, some d541] := by check

/-- No. 85: the total of the National Assembly is the delegates who can attend. -/
theorem holding_85 :
    holds interpretations 85 zh!"應以依法選出而能應召集會之國民大會代表人數為計算標準" = true := by check

/-- No. 419: one person as vice president and premier affects the design of succession. -/
theorem holding_419 :
    holds interpretations 419 zh!"此項兼任如遇總統缺位或不能視事時，將影響憲法所規定繼任或代行職權之設計" = true := by
  check

/-- No. 470: the text has no rule (an oversight of the amendment), and the 1994 text applies. -/
theorem holding_470 :
    holds interpretations 470 zh!"現行憲法增修條文漏未規定，要屬修憲之疏失" = true ∧
    holds interpretations 470 zh!"應適用八十三年八月一日修正公布之憲法增修條文第四條規定程序為之" = true := by check

/-- Article 4 of the 1994 text, which No. 470 applies, gives the consent to the National Assembly. -/
theorem holding_470_points_at_national_assembly :
    (AA1994.article? 4).map (·.says zh!"由總統提名，經國民大會同意任命之") = some true := by check

/-- No. 499: the 1999 amendment is void from the day of the interpretation, and the 1997 text applies. -/
theorem holding_499 :
    holds interpretations 499 zh!"應自本解釋公布之日起失其效力，八十六年七月二十一日修正公布之原增修條文繼續適用" = true := by
  check

/-- No. 541: the text has no rule, and the Legislative Yuan confirms. -/
theorem holding_541 :
    holds interpretations 541 zh!"現行憲法增修條文未設規定" = true ∧
    holds interpretations 541 zh!"其任命之程序，應由總統提名，經立法院同意任命之" = true := by check

/-! ## Who confirms a justice, 1997 to 2003 -/

/-- From 21 July 1997 until 26 November 1998, neither the text nor an interpretation names a body
that confirms a justice. -/
theorem justices_nobody_before_470 : ∀ d : Date, d1997 ≤ d → d < d470 → justiceConsentOn d = none := by
  intro d h1 h2
  have hr := regimeOn_1997 h1 (Nat.lt_trans h2 (by decide))
  have a : ¬ d541 ≤ d := Date.not_le_of_lt (Nat.lt_trans h2 (by decide))
  have b : ¬ d470 ≤ d := Date.not_le_of_lt h2
  rw [consentOn_delayed hr rfl]
  simp only [a, b, ↓reduceIte]

/-- From No. 470 until 24 April 2000 the National Assembly confirms, and it can meet. This holds
under the 1997 text, under the 1999 text, and after No. 499 voids the 1999 text. -/
theorem justices_470_works : ∀ d : Date, d470 ≤ d → d < d2000 →
    justiceConsentOn d = some .nationalAssembly ∧ justiceConsentWorks d = true := by
  intro d h1 h2
  have h541 : ¬ d541 ≤ d := Date.not_le_of_lt (Nat.lt_trans h2 (by decide))
  have hc : ∀ r, regimeOn d = r → justiceClauseDelayed r = true →
      Body.presence r .nationalAssembly = .standing →
      justiceConsentOn d = some .nationalAssembly ∧ justiceConsentWorks d = true := by
    intro r hr hd hp
    have h := consentOn_delayed hr hd
    simp only [h541, h1, ↓reduceIte] at h
    exact ⟨h, by simp [justiceConsentWorks, h, canAct, hr, hp]⟩
  by_cases a : d < d1999
  · exact hc _ (regimeOn_1997 (Date.le_trans (by decide) h1) a) rfl rfl
  · by_cases b : d < d499
    · exact hc _ (regimeOn_1999 (Nat.not_lt.mp a) b) rfl rfl
    · exact hc _ (regimeOn_after_499 (Nat.not_lt.mp b) h2) rfl rfl

/-- From 25 April 2000 until 3 April 2002, No. 470 names the National Assembly, but the 2000 text
elects a National Assembly only for an amendment, a change of territory or an impeachment. The
body that the interpretation names cannot meet for a vote of consent. -/
theorem justices_470_cannot_work_after_2000 : ∀ d : Date, d2000 ≤ d → d < d541 →
    justiceConsentOn d = some .nationalAssembly ∧ justiceConsentWorks d = false := by
  intro d h1 h2
  have hr := regimeOn_2000 h1 (Nat.lt_trans h2 (by decide))
  have h := consentOn_delayed hr rfl
  have a : ¬ d541 ≤ d := Date.not_le_of_lt h2
  have b : d470 ≤ d := Date.le_trans (by decide) h1
  simp only [a, b, ↓reduceIte] at h
  exact ⟨h, by simp [justiceConsentWorks, h, canAct, hr, Body.presence, naTriggers]⟩

/-- From No. 541 until 31 December 2002 the Legislative Yuan confirms, and it can meet. -/
theorem justices_541_works : ∀ d : Date, d541 ≤ d → d < d2003 →
    justiceConsentOn d = some .legislativeYuan ∧ justiceConsentWorks d = true := by
  intro d h1 h2
  have hr := regimeOn_2000 (Date.le_trans (by decide) h1) h2
  have h := consentOn_delayed hr rfl
  simp only [h1, ↓reduceIte] at h
  exact ⟨h, by simp [justiceConsentWorks, h, canAct, hr, Body.presence]⟩

/-- With the interpretations, the days from 21 July 1997 until 2003 on which no body can confirm
a justice are exactly two periods: before No. 470, and from the 2000 text until No. 541. -/
theorem justices_days_without_a_body : ∀ d : Date, d1997 ≤ d → d < d2003 →
    (justiceConsentWorks d = false ↔ d < d470 ∨ (d2000 ≤ d ∧ d < d541)) := by
  intro d h1 h2
  by_cases a : d < d470
  · have := justices_nobody_before_470 d h1 a
    simp [justiceConsentWorks, this, a]
  · have a' : d470 ≤ d := Nat.not_lt.mp a
    by_cases b : d < d2000
    · have := (justices_470_works d a' b).2
      have nb : ¬ d2000 ≤ d := Date.not_le_of_lt b
      simp [this, a, nb]
    · have b' : d2000 ≤ d := Nat.not_lt.mp b
      by_cases c : d < d541
      · have := (justices_470_cannot_work_after_2000 d b' c).2
        simp [this, b', c]
      · have := (justices_541_works d (Nat.not_lt.mp c) h2).2
        simp [this, a, c]

/-! ## The total of the National Assembly (No. 85) -/

/-- From 12 February 1960 the total is the delegates who can attend, on every day. -/
theorem total_rule_from_85 : ∀ d : Date, d85 ≤ d → totalRuleOn d = .canAttend := by
  intro d h
  simp [totalRuleOn, h]

/-- For every assembly and both ways to count the total: if fewer than two thirds of the total
can attend, no vote can amend the constitution under Article 174(1). -/
theorem amendment_needs_two_thirds_able : ∀ (a : Assembly) (r : TotalRule),
    3 * a.able < 2 * a.total r → (naAmend []).passes (a.best r) = false := by
  intro a r h
  simp only [Step.passes, naAmend, checkQuota, Quota.ok, Assembly.best, Bool.and_eq_false_iff,
    decide_eq_false_iff_not]
  omega

/-- Counted by seats, the National Assembly of 1960 cannot amend: 1,578 delegates are fewer than
two thirds of 3,045 seats. -/
theorem amendment_1960_by_seats : (naAmend []).passes (assembly1960.best .seats) = false := by check

/-- Counted as No. 85 says, the same assembly can amend. -/
theorem amendment_1960_with_85 : (naAmend []).passes (assembly1960.best .canAttend) = true := by check

/-- With the total that No. 85 gives, an assembly of any size can amend when every delegate who
can attend votes yes. -/
theorem amendment_with_85_always_possible : ∀ a : Assembly, 0 < a.able →
    (naAmend []).passes (a.best .canAttend) = true := by
  intro a h
  simp only [Step.passes, naAmend, checkQuota, Quota.ok, Assembly.best, Assembly.total, Bool.and_eq_true,
    decide_eq_true_eq]
  refine ⟨⟨⟨⟨?_, ?_⟩, trivial⟩, ?_⟩, trivial⟩ <;> omega

/-! ## The vice president as premier (No. 419) -/

/-- The text makes the premier act for the president in two of the 27 combinations: both the
president and the vice president unable, or both offices vacant. -/
theorem premier_acts_in_two_cases :
    Situation.all.filter (fun s => acting false s == some .premier) =
      [⟨.unable, .unable, .serving⟩, ⟨.vacant, .vacant, .serving⟩] := by check

/-- When one person is vice president and premier, the premier acts for the president in no
combination: the second person that Article 49 names is lost. -/
theorem same_person_premier_never_acts : ∀ s : Situation, s.samePerson = true →
    acting false s ≠ some .premier ∧ acting true s ≠ some .premier := by
  intro s
  rcases s with ⟨p, v, m⟩
  cases p <;> cases v <;> cases m <;> decide

/-- When one person is vice president and premier, 3 of the 9 combinations have nobody to act,
even with the vice premier standing in for the premier. -/
theorem same_person_gaps :
    Situation.all.filter (fun s => s.samePerson && acting true s == none) =
      [⟨.unable, .unable, .unable⟩, ⟨.unable, .vacant, .vacant⟩, ⟨.vacant, .unable, .unable⟩] := by check

end TaiwanLaw
