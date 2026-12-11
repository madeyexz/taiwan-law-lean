import TaiwanLaw.Timeline

/-! # The five branches (五院): Executive, Legislative, Judicial, Examination, Control -/

namespace TaiwanLaw.Statements
open TaiwanLaw

/-! ## Executive Yuan (行政院) -/

/-- Article 53: the Executive Yuan is the highest administrative organ. -/
theorem ey_1947_role : originalSays 53 zh!"行政院為國家最高行政機關" := by check

/-- Article 55: the premier is nominated by the president with the consent of the Legislative Yuan. -/
theorem ey_1947_consent : originalSays 55 zh!"行政院院長由總統提名，經立法院同意任命之" := by check

/-- Article 55 applies as written until 1997. -/
theorem ey_1994_55 : statusOn d1994 55 = .original := by check

/-- 1997: the president appoints the premier, with no consent of the Legislative Yuan. -/
theorem ey_1997_appoint : additionalSays d1997 3 zh!"行政院院長由總統任命之" := by check

/-- 1997: Article 55 stops applying. -/
theorem ey_1997_55 : statusOn d1997 55 = .suspended := by check

/-- 1997: Article 57 (responsibility to the Legislative Yuan) is replaced in full. -/
theorem ey_1997_57 : statusOn d1997 57 = .suspended ∧ statusOn ⟨1997, 7, 20⟩ 57 = .original := by check

/-- Article 57: a veto is overridden by two thirds of the legislators present. -/
theorem ey_1947_override : originalSays 57 zh!"如經出席立法委員三分之二維持原決議" := by check

/-- 1997: a veto is overridden by one half of all legislators. -/
theorem ey_1997_override : additionalSays d1997 3 zh!"如經全體立法委員二分之一以上決議維持原案" := by check

/-- 1997: the Legislative Yuan may pass a vote of no confidence in the premier. -/
theorem ey_1997_no_confidence : additionalSays d1997 3 zh!"對行政院院長提出不信任案" := by check

/-- 1997: the vote is by open ballot within 48 hours, after 72 hours. -/
theorem ey_1997_vote : additionalSays d1997 3 zh!"不信任案提出七十二小時後，應於四十八小時內以記名投票表決之" := by check

/-- The 1947 text has no vote of no confidence. -/
theorem ey_1947_no_confidence : originalSays 57 zh!"不信任案" = false := by check

/-- 1997: the size and structure of government agencies may be set by a framework law. -/
theorem ey_1997_framework : additionalSays d1997 3 zh!"得以法律為準則性之規定" := by check

/-- Articles 55 and 57 are still suspended today. -/
theorem ey_today : statusOn dToday 55 = .suspended ∧ statusOn dToday 57 = .suspended := by check

/-! ## Legislative Yuan (立法院) -/

/-- Article 62: the Legislative Yuan exercises legislative power on behalf of the people. -/
theorem ly_1947_role : originalSays 62 zh!"代表人民行使立法權" := by check

/-- Article 65: legislators serve three-year terms. -/
theorem ly_1947_term : originalSays 65 zh!"立法委員之任期為三年" := by check

/-- 1972: legislators added in the free area are re-elected every three years. -/
theorem ly_1972_added : temporaryAnySays d1972 zh!"立法委員每三年改選" := by check

/-- 1991: legislators are elected from the free area, notwithstanding Article 64. -/
theorem ly_1991_64 : statusOn d1991 64 = .modified := by check

/-- 1991: the second Legislative Yuan takes office on 1 February 1993. -/
theorem ly_1991_second : additionalSays d1991 5 zh!"均自中華民國八十二年二月一日開始行使職權" := by check

/-- 1997: from the fourth term, 225 legislators. -/
theorem ly_1997_225 : additionalSays d1997 4 zh!"立法委員自第四屆起二百二十五人" := by check

/-- 1999 (void): a four-year term from 2002, overriding Article 65. -/
theorem ly_1999_65 : statusOn d1999 65 = .modified := by check

/-- After Interpretation No. 499, Article 65 (three years) applies as written again. -/
theorem ly_499_65 : statusOn d499 65 = .original := by check

/-- 2005: from the seventh term, 113 legislators with four-year terms. -/
theorem ly_2005_113 : additionalSays d2005 4 zh!"立法委員自第七屆起一百一十三人，任期四年" := by check

/-- 2005: Articles 64 and 65 are overridden. -/
theorem ly_2005_64_65 : statusOn d2005 64 = .modified ∧ statusOn d2005 65 = .modified := by check

/-- 2005: 73 district seats, one per county or city at least. -/
theorem ly_2005_districts : additionalSays d2005 4 zh!"自由地區直轄市、縣市七十三人。每縣市至少一人" := by check

/-- 2005: 34 party-list seats, including citizens abroad. -/
theorem ly_2005_list : additionalSays d2005 4 zh!"全國不分區及僑居國外國民共三十四人" := by check

/-- 2005: single-member districts. -/
theorem ly_2005_smd : additionalSays d2005 4 zh!"按應選名額劃分同額選舉區選出之" := by check

/-- 2005: a party needs 5% of the party vote to win list seats. -/
theorem ly_2005_threshold : additionalSays d2005 4 zh!"由獲得百分之五以上政黨選舉票之政黨依得票比率選出之" := by check

/-- 2005: at least half of each party's elected list are women. -/
theorem ly_2005_women : additionalSays d2005 4 zh!"婦女不得低於二分之一" := by check

/-- Article 74: legislators may not be arrested without the Yuan's permission. -/
theorem ly_1947_immunity : originalSays 74 zh!"非經立法院許可，不得逮捕或拘禁" := by check

/-- 1997: the immunity is limited to the session, and Article 74 stops applying. -/
theorem ly_1997_immunity : additionalSays d1997 4 zh!"在會期中，非經立法院許可" := by check

theorem ly_1997_74 : statusOn d1997 74 = .suspended ∧ statusOn d1994 74 = .original := by check

/-- 2005: territory changes are proposed by the Legislative Yuan and decided by referendum. -/
theorem ly_2005_territory : additionalSays d2005 4 zh!"提出領土變更案" := by check

/-! ## Judicial Yuan (司法院) -/

/-- Article 78: the Judicial Yuan interprets the constitution. -/
theorem jy_1947_interpret : originalSays 78 zh!"司法院解釋憲法" := by check

/-- Article 78 has never been changed. -/
theorem jy_78_today : statusOn dToday 78 = .original := by check

/-- Article 79: justices are confirmed by the Control Yuan. -/
theorem jy_1947_consent : originalSays 79 zh!"經監察院同意任命之" := by check

/-- 1992: justices are confirmed by the National Assembly. -/
theorem jy_1992_consent : additionalSays d1992 13 zh!"由總統提名，經國民大會同意任命之" := by check

/-- 1992: the justices form a Constitutional Court to dissolve unconstitutional parties. -/
theorem jy_1992_parties : additionalSays d1992 13 zh!"組成憲法法庭審理政黨違憲之解散事項" := by check

/-- 1992: a party is unconstitutional if it endangers the free democratic constitutional order. -/
theorem jy_1992_ffdo : additionalSays d1992 13 zh!"危害中華民國之存在或自由民主之憲政秩序者為違憲" := by check

/-- 1997: fifteen justices, from 2003. -/
theorem jy_1997_fifteen : additionalSays d1997 5 zh!"司法院設大法官十五人" := by check

/-- 1997: eight-year terms, not renewable. -/
theorem jy_1997_term : additionalSays d1997 5 zh!"司法院大法官任期八年，不分屆次，個別計算，並不得連任" := by check

/-- 1997: the Executive Yuan may not cut the judicial budget. -/
theorem jy_1997_budget : additionalSays d1997 5 zh!"行政院不得刪減" := by check

/-- 2000: justices are confirmed by the Legislative Yuan. -/
theorem jy_2000_consent : additionalSays d2000 5 zh!"經立法院同意任命之" := by check

/-- 2000: justices (other than career judges) lose life tenure under Article 81. -/
theorem jy_2000_81 : statusOn d2000 81 = .modified ∧ statusOn d1997 81 = .original := by check

/-- 2005: the Constitutional Court also tries impeachments of the president. -/
theorem jy_2005_impeach : additionalSays d2005 5 zh!"審理總統、副總統之彈劾及政黨違憲之解散事項" := by check

/-! ## Examination Yuan (考試院) -/

/-- Article 85: examinations are held with quotas by province. -/
theorem exy_1947_quota : originalSays 85 zh!"按省區分別規定名額，分區舉行考試" := by check

/-- 1992: the provincial quota stops applying. -/
theorem exy_1992_quota : additionalSays d1992 14 zh!"分區舉行考試之規定，停止適用" := by check

/-- 1992: the functions of the Examination Yuan are narrowed (Article 83 does not apply). -/
theorem exy_1992_83 : statusOn d1992 83 = .modified ∧ statusOn d1991 83 = .original := by check

/-- Article 84: members are confirmed by the Control Yuan. -/
theorem exy_1947_consent : originalSays 84 zh!"經監察院同意任命之" := by check

/-- 1992: by the National Assembly. -/
theorem exy_1992_consent : additionalSays d1992 14 zh!"經國民大會同意任命之" := by check

/-- 2000: by the Legislative Yuan. -/
theorem exy_2000_consent : additionalSays d2000 6 zh!"經立法院同意任命之" := by check

/-! ## Control Yuan (監察院) -/

/-- Article 90: the Control Yuan exercises consent, impeachment, censure, and audit. -/
theorem cy_1947_powers : originalSays 90 zh!"行使同意、彈劾、糾舉及審計權" := by check

/-- Article 91: members are elected by provincial and municipal councils. -/
theorem cy_1947_elected : originalSays 91 zh!"由各省市議會" := by check

/-- 1991: members are still elected by councils, from the free area. -/
theorem cy_1991_councils : additionalSays d1991 3 zh!"監察院監察委員由省、市議會依左列規定選出之" := by check

theorem cy_1991_91 : statusOn d1991 91 = .modified := by check

/-- 1992: the Control Yuan loses its power of consent. -/
theorem cy_1992_powers : additionalSays d1992 15 zh!"行使彈劾、糾舉及審計權" := by check

/-- 1992: 29 members nominated by the president. -/
theorem cy_1992_29 : additionalSays d1992 15 zh!"監察院設監察委員二十九人" := by check

/-- 1992: Articles 91-93 (election, president, term) stop applying. -/
theorem cy_1992_91_93 :
    [91, 92, 93].all (fun n => statusOn d1992 n == Status.suspended) := by check

/-- 1992: Articles 101-102 (immunities of Control Yuan members) stop applying too. -/
theorem cy_1992_101_102 : statusOn d1992 101 = .suspended ∧ statusOn d1992 102 = .suspended := by check

/-- 1994: members must be above parties and act independently. -/
theorem cy_1994_independent : additionalSays d1994 6 zh!"監察委員須超出黨派以外，依據法律獨立行使職權" := by check

/-- 2005: members are confirmed by the Legislative Yuan. -/
theorem cy_2005_consent : additionalSays d2005 7 zh!"經立法院同意任命之" := by check

/-- 1992-1997: the Control Yuan impeaches the president. -/
theorem cy_1994_impeach_president : additionalSays d1994 6 zh!"監察院對於總統、副總統之彈劾案" := by check

/-- 1997: it no longer does. -/
theorem cy_1997_no_impeach_president : additionalSays d1997 7 zh!"總統、副總統之彈劾案" = false := by check

end TaiwanLaw.Statements
