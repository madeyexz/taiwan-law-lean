import TaiwanLaw.Timeline

/-! # The President (總統): election, term, emergency powers, removal -/

namespace TaiwanLaw.Statements
open TaiwanLaw

/-! ## Term limits -/

/-- Article 47: a six-year term, with one re-election. -/
theorem pres_1947_term : originalSays 47 zh!"總統副總統之任期為六年，連選得連任一次" := by check

/-- 1948: the first Temporary Provisions do not touch Article 47. -/
theorem pres_1948_47 : statusOn d1948 47 = .original := by check

/-- 1960: during mobilization the president may be re-elected without the two-term limit. -/
theorem pres_1960_unlimited : temporarySays d1960 3 zh!"總統副總統得連選連任，不受憲法第四十七條連任一次之限制" := by check

/-- 1960: Article 47 is overridden. -/
theorem pres_1960_47 : statusOn d1960 47 = .modified := by check

/-- The term-limit exception stays in every later version of the Temporary Provisions. -/
theorem pres_1972_unlimited : temporaryAnySays d1972 zh!"連任一次之限制" := by check

/-- 1991: with the Temporary Provisions gone, Article 47 applies as written again. -/
theorem pres_1991_47_restored : statusOn d1991 47 = .original := by check

/-- 1992: from the ninth president, the term is four years with one re-election. -/
theorem pres_1992_four_years : additionalSays d1992 12 zh!"自第九任總統、副總統起為四年，連選得連任一次" := by check

theorem pres_1992_47 : statusOn d1992 47 = .modified := by check

/-- 1997: the clause about the ninth president is dropped; the term is simply four years. -/
theorem pres_1997_four_years : additionalSays d1997 2 zh!"總統、副總統之任期為四年，連選得連任一次" := by check

/-- The four-year term is in force today. -/
theorem pres_today_four_years : additionalSays dToday 2 zh!"任期為四年，連選得連任一次" := by check

/-! ## Who elects the president -/

/-- Article 27: in 1947 the National Assembly elects the president. -/
theorem pres_1947_by_assembly : originalSays 27 zh!"選舉總統副總統" := by check

/-- 1992: the president is to be elected by all the people of the free area from 1996. -/
theorem pres_1992_by_people : additionalSays d1992 12 zh!"由中華民國自由地區全體人民選舉之" := by check

/-- 1992: the method (direct or not) is left to a later amendment. -/
theorem pres_1992_method_open : additionalSays d1992 12 zh!"前項選舉之方式" := by check

/-- 1992: the text does not yet say "directly". -/
theorem pres_1992_not_direct : additionalSays d1992 12 zh!"直接選舉" = false := by check

/-- 1994: the president is elected directly. -/
theorem pres_1994_direct : additionalSays d1994 2 zh!"全體人民直接選舉之" := by check

/-- 1994: the ticket with the most votes wins (plurality). -/
theorem pres_1994_plurality : additionalSays d1994 2 zh!"以得票最多之一組為當選" := by check

/-- 1994: the president and vice president run on one joint ticket. -/
theorem pres_1994_joint_ticket : additionalSays d1994 2 zh!"總統、副總統候選人應聯名登記" := by check

/-- 1994: citizens abroad may return to vote, as a law prescribes. -/
theorem pres_1994_abroad : additionalSays d1994 2 zh!"返國行使選舉權" := by check

/-- Direct election is still the rule today. -/
theorem pres_today_direct : additionalSays dToday 2 zh!"直接選舉" := by check

/-! ## Countersignature -/

/-- Article 37: the premier must countersign laws and orders. -/
theorem pres_1947_countersign : originalSays 37 zh!"須經行政院院長之副署" := by check

/-- 1994: appointments that need consent no longer need the premier's countersignature. -/
theorem pres_1994_countersign : additionalSays d1994 2 zh!"無須行政院院長之副署" := by check

theorem pres_1994_37 : statusOn d1994 37 = .modified := by check

/-- 1994: dismissal of a premier takes effect only once the next premier is confirmed. -/
theorem pres_1994_premier_dismissal : additionalSays d1994 2 zh!"行政院院長之免職命令，須新提名之行政院院長經立法院同意後生效" := by check

/-- 1997: that rule goes, because the premier no longer needs confirmation. -/
theorem pres_1997_no_dismissal_rule : additionalAnySays d1997 zh!"免職命令" = false := by check

/-- 1997: the appointment of the premier and dissolution orders need no countersignature. -/
theorem pres_1997_countersign : additionalSays d1997 2 zh!"總統發布行政院院長與依憲法經國民大會或立法院同意任命人員之任免命令及解散立法院之命令" := by check

/-! ## Emergency powers -/

/-- Article 39: martial law needs the approval of the Legislative Yuan. -/
theorem pres_1947_martial_law : originalSays 39 zh!"總統依法宣布戒嚴，但須經立法院之通過或追認" := by check

/-- Article 43: emergency decrees need a law (緊急命令法) to exist first. -/
theorem pres_1947_emergency : originalSays 43 zh!"依緊急命令法" := by check

/-- 1948: the president may take emergency measures (緊急處分) without the procedures of Articles 39 and 43. -/
theorem pres_1948_emergency : temporarySays d1948 1 zh!"緊急處分，不受憲法第三十九條或第四十三條所規定程序之限制" := by check

theorem pres_1948_39_43 : statusOn d1948 39 = .modified ∧ statusOn d1948 43 = .modified := by check

/-- 1948: the Legislative Yuan may change or end an emergency measure. -/
theorem pres_1948_ly_check : temporarySays d1948 2 zh!"變更或廢止之" := by check

/-- 1991: Article 39 (martial law) applies as written again. -/
theorem pres_1991_39 : statusOn d1991 39 = .original := by check

/-- 1991: emergency orders (緊急命令) replace emergency measures, with ratification in ten days. -/
theorem pres_1991_emergency : additionalSays d1991 7 zh!"但須於發布命令後十日內提交立法院追認" := by check

/-- 1991: an order not ratified lapses at once. -/
theorem pres_1991_lapse : additionalSays d1991 7 zh!"該緊急命令立即失效" := by check

/-- 1994: the emergency-order clause moves to Article 2. -/
theorem pres_1994_emergency : additionalSays d1994 2 zh!"發布緊急命令" := by check

/-- Article 43 has been overridden every day since 1948. -/
theorem pres_43_always_modified :
    [d1948, d1954, d1960, d1966a, d1966b, d1972, d1991, d1992, d1994, d1997, d1999, d499, d2000, d2005].all
      (fun d => statusOn d 43 == .modified) := by check

/-! ## Dissolving the Legislative Yuan -/

/-- 1997: after a vote of no confidence, the president may dissolve the Legislative Yuan. -/
theorem pres_1997_dissolve : additionalSays d1997 2 zh!"得宣告解散立法院" := by check

/-- 1997: not during martial law or an emergency order. -/
theorem pres_1997_dissolve_limit : additionalSays d1997 2 zh!"但總統於戒嚴或緊急命令生效期間，不得解散立法院" := by check

/-- 1994 had no power to dissolve. -/
theorem pres_1994_no_dissolve : additionalAnySays d1994 zh!"解散立法院" = false := by check

/-! ## National Security Council -/

/-- 1966: the president may set up a mobilization organ. -/
theorem pres_1966_organ : temporaryAnySays d1966b zh!"設置動員戡亂機構" := by check

/-- 1991: the president may set up a National Security Council. -/
theorem pres_1991_nsc : additionalSays d1991 9 zh!"得設國家安全會議" := by check

theorem pres_2005_nsc : additionalSays d2005 2 zh!"國家安全會議" := by check

/-! ## Vacancy -/

/-- Article 49: if both offices are vacant, the president of the Executive Yuan acts. -/
theorem pres_1947_vacancy : originalSays 49 zh!"由行政院院長代行其職權" := by check

/-- 1994: a vice-presidential vacancy is filled by the National Assembly. -/
theorem pres_1994_vp_by_na : additionalSays d1994 2 zh!"召集國民大會補選" := by check

/-- 2000: a vice-presidential vacancy is filled by the Legislative Yuan. -/
theorem pres_2000_vp_by_ly : additionalSays d2000 2 zh!"由立法院補選" := by check

/-- 1994: if both are vacant, a new election by the people is held. -/
theorem pres_1994_both_vacant : additionalSays d1994 2 zh!"依本條第一項規定補選總統、副總統" := by check

/-! ## Recall and impeachment -/

/-- 1992: the National Assembly may recall with a two-thirds vote of all delegates. -/
theorem pres_1992_recall : additionalSays d1992 12 zh!"由國民大會代表提出之罷免案" := by check

/-- 1994: a recall proposed by the Assembly needs a vote of the people. -/
theorem pres_1994_recall_vote : additionalSays d1994 2 zh!"經中華民國自由地區選舉人總額過半數之投票" := by check

/-- 2000: the Legislative Yuan proposes a recall, then the people vote. -/
theorem pres_2000_recall : additionalSays d2000 2 zh!"須經全體立法委員四分之一之提議，全體立法委員三分之二之同意後提出" := by check

/-- Article 100: the Control Yuan impeaches the president, to the National Assembly. -/
theorem pres_1947_impeach : originalSays 100 zh!"向國民大會提出之" := by check

/-- 1994: the Control Yuan impeaches, the National Assembly decides. -/
theorem pres_1994_impeach : additionalSays d1994 2 zh!"監察院向國民大會提出之總統、副總統彈劾案" := by check

/-- 1997: impeachment moves to the Legislative Yuan, for treason only. -/
theorem pres_1997_impeach : additionalSays d1997 4 zh!"總統、副總統犯內亂或外患罪之彈劾案" := by check

/-- 2000: the limit to treason is dropped. -/
theorem pres_2000_impeach_any : additionalAnySays d2000 zh!"犯內亂或外患罪" = false := by check

/-- 2005: the Constitutional Court decides impeachments. -/
theorem pres_2005_court : additionalSays d2005 2 zh!"經憲法法庭判決成立時，被彈劾人應即解職" := by check

/-- 2005: Article 100 stays modified. -/
theorem pres_2005_100 : statusOn d2005 100 = .modified := by check

end TaiwanLaw.Statements
