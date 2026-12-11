import TaiwanLaw.Timeline

/-! # Rights, local government, basic national policies, and amendment -/

namespace TaiwanLaw.Statements
open TaiwanLaw

/-! ## Rights (Chapter II) -/

/-- Articles 7-24, the rights and duties of the people, have never been suspended or overridden. -/
theorem rights_never_changed :
    [d1947effective, d1948, d1960, d1966a, d1966b, d1972, d1991, d1992, d1994, d1997, d1999,
      d499, d2000, d2005, dToday].all
      (fun d => (List.range' 7 18).all (fun n => statusOn d n == Status.original)) := by check

/-- Article 7: equality before the law. -/
theorem rights_equality : originalSays 7 zh!"在法律上一律平等" := by check

/-- Article 8 has four paragraphs, including the 24-hour rule for habeas corpus. -/
theorem rights_8_paras : ((original 8).map (·.paras.length)) = some 4 := by check

theorem rights_8_24h : originalSays 8 zh!"至遲於二十四小時內移送該管法院審問" := by check

/-- Article 9: civilians are not tried by military courts. -/
theorem rights_9 : originalSays 9 zh!"人民除現役軍人外，不受軍事審判" := by check

/-- Article 11: freedom of speech, teaching, writing, and publication. -/
theorem rights_11 : originalSays 11 zh!"人民有言論、講學、著作及出版之自由" := by check

/-- Article 22: other freedoms are protected too. -/
theorem rights_22 : originalSays 22 zh!"均受憲法之保障" := by check

/-- Article 23: the limit on limits (proportionality). -/
theorem rights_23 : originalSays 23 zh!"不得以法律限制之" := by check

/-! ## Local government -/

/-- Article 113: a province has an elected governor. -/
theorem local_1947_governor : originalSays 113 zh!"省長由省民選舉之" := by check

/-- 1992: local government is set by law, notwithstanding Articles 112-115 and 122. -/
theorem local_1992 :
    [112, 113, 114, 115, 122].all (fun n => statusOn d1992 n == Status.modified) := by check

/-- 1994: governors and county magistrates are elected by the people. -/
theorem local_1994_elected : additionalSays d1994 8 zh!"省長、縣長分別由省民、縣民選舉之" := by check

/-- 1997: the province gets an appointed council of nine instead (the \"freeze\" of the province). -/
theorem local_1997_nine : additionalSays d1997 9 zh!"省設省政府，置委員九人" := by check

/-- 1997: elections for the Taiwan Provincial Assembly and governor stop after 1998. -/
theorem local_1997_stop : additionalSays d1997 9 zh!"停止辦理" := by check

/-- 1997: Article 109 (provincial legislation) is overridden as well. -/
theorem local_1997_109 : statusOn d1997 109 = .modified ∧ statusOn d1994 109 = .original := by check

/-- 2005: no article in force mentions a provincial governor (省長). -/
theorem local_2005_no_governor : additionalAnySays d2005 zh!"省長" = false := by check

/-- Counties still elect their councils and magistrates. -/
theorem local_2005_county : additionalSays d2005 9 zh!"縣設縣政府，置縣長一人，由縣民選舉之" := by check

/-! ## Basic national policies -/

/-- Article 164: a minimum share of the budget for education (15% central). -/
theorem policy_1947_education : originalSays 164 zh!"在中央不得少於其預算總額百分之十五" := by check

/-- 1997: the minimum is removed; education is only funded first. -/
theorem policy_1997_164 : statusOn d1997 164 = .modified ∧ statusOn d1994 164 = .original := by check

/-- 1994: national health insurance. -/
theorem policy_1994_nhi : additionalSays d1994 9 zh!"國家應推行全民健康保險" := by check

/-- 1994: equality of women and men. -/
theorem policy_1994_women : additionalSays d1994 9 zh!"消除性別歧視" := by check

/-- 1997: multiculturalism and indigenous languages. -/
theorem policy_1997_multicultural : additionalSays d1997 10 zh!"國家肯定多元文化，並積極維護發展原住民族語言及文化" := by check

/-- 2005: veterans. -/
theorem policy_2005_veterans : additionalSays d2005 10 zh!"國家應尊重軍人對社會之貢獻" := by check

/-- 2005: Penghu is named with Kinmen and Matsu; in 1997 it was not. -/
theorem policy_penghu :
    additionalSays d2005 10 zh!"對於澎湖、金門及馬祖地區人民亦同" ∧
    additionalAnySays d1997 zh!"澎湖" = false := by check

/-- 1991: relations between the free area and the mainland may be regulated by special law. -/
theorem policy_1991_cross_strait : additionalSays d1991 10 zh!"自由地區與大陸地區間人民權利義務關係" := by check

theorem policy_today_cross_strait : additionalSays dToday 11 zh!"自由地區與大陸地區間人民權利義務關係" := by check

/-! ## Amending the constitution -/

/-- Article 174: two methods, by the National Assembly or proposed by the Legislative Yuan. -/
theorem amend_1947 : originalSays 174 zh!"提請國民大會複決" := by check

/-- Article 174 is untouched until 2000. -/
theorem amend_1997_174 : statusOn d1997 174 = .original := by check

/-- 2005: an amendment needs a referendum with more than half of all eligible voters. -/
theorem amend_2005_referendum : additionalSays d2005 12 zh!"有效同意票過選舉人總額之半數，即通過之" := by check

/-- 2005: the proposal needs three quarters of legislators present, out of a quorum of three quarters. -/
theorem amend_2005_ly : additionalSays d2005 12 zh!"須經立法院立法委員四分之一之提議，四分之三之出席，及出席委員四分之三之決議" := by check

/-- Article 4 (territory) is overridden from 2000 and stays overridden today. -/
theorem amend_territory : statusOn d1997 4 = .original ∧ statusOn d2000 4 = .modified ∧ statusOn dToday 4 = .modified := by check

/-! ## Whole-text counts today -/

/-- Today, 19 of the 175 articles are suspended. -/
theorem today_suspended :
    articlesWith dToday .suspended = [25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 55, 57, 74, 91, 92, 93, 101, 102, 135] := by check

end TaiwanLaw.Statements
