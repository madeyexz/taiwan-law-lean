import TaiwanLaw.Timeline

/-! # The National Assembly (國民大會): from electing the president to abolition -/

namespace TaiwanLaw.Statements
open TaiwanLaw

/-! ## 1947 -/

/-- Article 25: the National Assembly exercises political powers on behalf of the whole people. -/
theorem na_1947_role : originalSays 25 zh!"代表全國國民行使政權" := by check

/-- Article 27: the National Assembly elects the president and vice president. -/
theorem na_1947_elects_president : originalSays 27 zh!"選舉總統副總統" := by check

/-- Article 27: the National Assembly amends the constitution. -/
theorem na_1947_amends : originalSays 27 zh!"修改憲法" := by check

/-- Article 28: delegates are elected every six years. -/
theorem na_1947_six_years : originalSays 28 zh!"國民大會代表每六年改選一次" := by check

/-- Article 29: the Assembly meets ninety days before the president's term ends. -/
theorem na_1947_meets : originalSays 29 zh!"每屆總統任滿前九十日集會" := by check

/-- Article 4: the territory can change only by resolution of the National Assembly. -/
theorem na_1947_territory : originalSays 4 zh!"非經國民大會之決議，不得變更之" := by check

/-- Article 174: an amendment needs a two-thirds quorum and three-quarters of those present. -/
theorem na_1947_amend_threshold :
    originalSays 174 zh!"代表總額五分之一之提議，三分之二之出席，及出席代表四分之三之決議" := by check

/-- Articles 25-34 (Chapter III) apply as written in 1947. -/
theorem na_1947_all_original :
    (List.range' 25 10).all (fun n => statusOn d1947effective n == .original) := by check

/-! ## Temporary Provisions -/

/-- 1966: the Assembly may make rules to exercise initiative and referendum on national laws. -/
theorem na_1966_initiative : temporaryAnySays d1966a zh!"創制中央法律原則與複決中央法律" := by check

/-- 1966: this overrides the condition in Article 27(2). -/
theorem na_1966_overrides_27 : statusOn d1966a 27 = .modified := by check

/-- 1972: supplementary elections add delegates in the free area, notwithstanding Article 26. -/
theorem na_1972_supplementary : temporaryAnySays d1972 zh!"在自由地區增加中央民意代表名額" := by check

theorem na_1972_overrides_26 : statusOn d1972 26 = .modified := by check

/-- 1972: delegates added this way are re-elected every six years. -/
theorem na_1972_added_six_years : temporaryAnySays d1972 zh!"增加名額選出之國民大會代表，每六年改選" := by check

/-! ## 1991: the second National Assembly -/

/-- 1991: delegates are elected from the free area, notwithstanding Articles 26 and 135. -/
theorem na_1991_free_area : additionalSays d1991 1 zh!"自由地區每直轄市、縣市各二人" := by check

/-- 1991: 80 delegates are elected nationwide by party list. -/
theorem na_1991_party_list : additionalSays d1991 1 zh!"全國不分區八十人" := by check

/-- 1991: the second Assembly is elected by 31 December 1991. -/
theorem na_1991_second_assembly :
    additionalSays d1991 5 zh!"第二屆國民大會代表應於中華民國八十年十二月三十一日前選出" := by check

/-- 1991: Articles 26 and 135 are overridden, not suspended. -/
theorem na_1991_26_modified : statusOn d1991 26 = .modified ∧ statusOn d1991 135 = .modified := by check

/-- 1991: Article 29 still applies as written. -/
theorem na_1991_29_original : statusOn d1991 29 = .original := by check

/-- 1991: indigenous peoples are called 山胞 (mountain compatriots). -/
theorem na_1991_shanbao : additionalSays d1991 1 zh!"平地山胞及山地山胞" := by check

/-! ## 1992: new powers of consent -/

/-- 1992: the Assembly gives consent to the president's nominees. -/
theorem na_1992_consent : additionalSays d1992 11 zh!"對總統提名之人員行使同意權" := by check

/-- 1992: the Assembly may hear a state-of-the-nation report from the president. -/
theorem na_1992_report : additionalSays d1992 11 zh!"得聽取總統國情報告" := by check

/-- 1992: from the third Assembly, delegates are elected every four years. -/
theorem na_1992_four_years : additionalSays d1992 11 zh!"每四年改選一次" := by check

/-- 1992: so Article 28 (six-year term) is modified. -/
theorem na_1992_28_modified : statusOn d1992 28 = .modified := by check

/-- 1992: Article 29 still applies as written. -/
theorem na_1992_29_original : statusOn d1992 29 = .original := by check

/-! ## 1994: speaker, and loss of the presidential election -/

/-- 1994: indigenous peoples are now called 原住民. -/
theorem na_1994_yuanzhumin : additionalSays d1994 1 zh!"平地原住民及山地原住民" := by check

/-- 1994: the term 山胞 is gone from the text. -/
theorem na_1994_no_shanbao : additionalAnySays d1994 zh!"山胞" = false := by check

/-- 1994: Article 27(1)(1)-(2), electing and recalling the president, no longer applies. -/
theorem na_1994_27 : additionalSays d1994 1 zh!"不適用憲法第二十七條第一項第一款、第二款之規定" := by check

/-- 1994: the Assembly fills a vacancy in the vice presidency. -/
theorem na_1994_vp : additionalSays d1994 1 zh!"補選副總統" := by check

/-- 1994: the Assembly gets a speaker and deputy speaker. -/
theorem na_1994_speaker : additionalSays d1994 1 zh!"設議長、副議長各一人" := by check

/-- 1994: the new rules for convening the Assembly override Article 29. -/
theorem na_1994_29_modified : statusOn d1994 29 = .modified := by check

/-- 1994: the Assembly sets its own procedures, notwithstanding Article 34. -/
theorem na_1994_34 : statusOn d1994 34 = .modified := by check

/-! ## 1997 -/

/-- 1997: impeachments of the president now come from the Legislative Yuan. -/
theorem na_1997_ly_impeachment : additionalSays d1997 1 zh!"議決立法院提出之總統、副總統彈劾案" := by check

/-- 1997: party-list seats need one woman for every four. -/
theorem na_1997_women : additionalSays d1997 1 zh!"每滿四人，應有婦女當選名額一人" := by check

/-! ## 1999 (void): the Assembly elected by proportion of legislative votes -/

/-- 1999: delegates would be allocated by each party's share of the Legislative Yuan vote. -/
theorem na_1999_proportional : additionalSays d1999 1 zh!"各政黨所推薦及獨立參選之候選人得票數之比例分配當選名額" := by check

/-- After Interpretation No. 499 the 1997 method of election applies again. -/
theorem na_499_direct_again : additionalSays d499 1 zh!"自由地區每直轄市、縣市各二人" := by check

/-! ## 2000: an ad hoc body -/

/-- 2000: 300 delegates are elected only when a proposal is pending. -/
theorem na_2000_300 : additionalSays d2000 1 zh!"國民大會代表三百人" := by check

/-- 2000: they are elected by proportional representation within three months. -/
theorem na_2000_proportional : additionalSays d2000 1 zh!"應於三個月內採比例代表制選出之" := by check

/-- 2000: the term of a delegate equals the session, and Article 28 stops applying. -/
theorem na_2000_28_suspended : statusOn d2000 28 = .suspended := by check

/-- 2000: a session lasts at most one month. -/
theorem na_2000_one_month : additionalSays d2000 1 zh!"國民大會集會以一個月為限" := by check

/-- 2000: the Assembly ratifies constitutional amendments proposed by the Legislative Yuan. -/
theorem na_2000_ratifies : additionalSays d2000 1 zh!"複決立法院所提之憲法修正案" := by check

/-- 2000: the Assembly no longer amends the constitution itself (Article 174(1) does not apply). -/
theorem na_2000_174 : statusOn d2000 174 = .modified := by check

/-- 1997: the president may give the Assembly a state-of-the-nation report. -/
theorem na_1997_report : additionalSays d1997 1 zh!"國情報告" := by check

/-- 2000: the report no longer goes to the Assembly ... -/
theorem na_2000_no_report : additionalSays d2000 1 zh!"國情報告" = false := by check

/-- ... it goes to the Legislative Yuan instead. -/
theorem na_2000_report_to_ly : additionalSays d2000 4 zh!"立法院於每年集會時，得聽取總統國情報告" := by check

/-! ## 2005: abolished -/

/-- 2005: Articles 25-34 and 135 stop applying. -/
theorem na_2005_suspended :
    (List.range' 25 10 ++ [135]).all (fun n => statusOn d2005 n == Status.suspended) := by check

/-- 2005: the suspension is written in Article 1. -/
theorem na_2005_text : additionalSays d2005 1 zh!"憲法第二十五條至第三十四條及第一百三十五條之規定，停止適用" := by check

/-- The day before the 2005 amendment, Article 28 is the only article of Chapter III suspended
in full (by the 2000 amendment). -/
theorem na_2004_only_28_suspended :
    (List.range' 25 10).filter (fun n => statusOn ⟨2005, 6, 9⟩ n == Status.suspended) = [28] := by check

/-- 2005: the voters of the free area vote on amendments instead of the Assembly. -/
theorem na_2005_referendum : additionalSays d2005 1 zh!"中華民國自由地區選舉人於立法院提出憲法修正案" := by check

/-- 2005: no article in force gives the National Assembly any power. -/
theorem na_2005_no_powers : additionalAnySays d2005 zh!"國民大會之職權" = false := by check

/-- 2000: the text in force still listed the Assembly's powers. -/
theorem na_2000_powers : additionalAnySays d2000 zh!"國民大會之職權" := by check

/-- The Assembly's chapter is still suspended today. -/
theorem na_today : statusOn dToday 25 = .suspended := by check

end TaiwanLaw.Statements
