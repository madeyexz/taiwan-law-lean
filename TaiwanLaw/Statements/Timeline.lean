import TaiwanLaw.Timeline

/-! # Which text is in force -/

namespace TaiwanLaw.Statements
open TaiwanLaw

/-! ## 1947: the constitution takes effect -/

/-- The constitution is promulgated on 1 January 1947 but is not in force until 25 December 1947. -/
theorem not_in_force_before_dec_1947 : statusOn ⟨1947, 12, 24⟩ 1 = .notInForce := by check

/-- On 25 December 1947 all 175 articles apply as written. -/
theorem all_original_dec_1947 : articlesWith d1947effective .original = List.range' 1 175 := by check

/-- No Temporary Provisions or Additional Articles exist before May 1948. -/
theorem nothing_layered_1947 : instrumentsOn ⟨1948, 5, 9⟩ = [] := by check

/-- The 1947 text has 175 articles, numbered 1 to 175. -/
theorem constitution_has_175 : constitution1947.map (·.no) = List.range' 1 175 := by check

/-! ## 1948-1991: the Temporary Provisions -/

/-- The Temporary Provisions take effect on 10 May 1948. -/
theorem tp_1948 : temporaryIdOn d1948 = "TP1948" := by check

/-- The 1954 resolution changes no text: the 1948 version stays in force. -/
theorem tp_1954_unchanged : temporaryIdOn d1954 = "TP1948" := by check

/-- The 1960 revision replaces the 1948 version. -/
theorem tp_1960 : temporaryIdOn d1960 = "TP1960" := by check

/-- The 1948 version is still in force the day before the 1960 revision. -/
theorem tp_1960_eve : temporaryIdOn ⟨1960, 3, 10⟩ = "TP1948" := by check

/-- The February 1966 revision. -/
theorem tp_1966a : temporaryIdOn d1966a = "TP1966a" := by check

/-- The March 1966 revision follows six weeks later. -/
theorem tp_1966b : temporaryIdOn d1966b = "TP1966b" := by check

/-- The 1972 revision is the last one. -/
theorem tp_1972 : temporaryIdOn d1972 = "TP1972" := by check

/-- The 1972 version is in force on the last day of the period of mobilization. -/
theorem tp_last_day : temporaryIdOn ⟨1991, 4, 30⟩ = "TP1972" := by check

/-- On 1 May 1991 the Temporary Provisions stop applying. -/
theorem tp_abolished : temporaryOn d1991 = none := by check

/-- The Temporary Provisions do not come back later. -/
theorem tp_gone_today : temporaryOn dToday = none := by check

/-- The Temporary Provisions grow from 4 paragraphs (1948) to 11 provisions (1972). -/
theorem tp_sizes : temporaryVersions.map (·.articles.length) = [4, 7, 8, 10, 11] := by check

/-- No Additional Articles exist while the Temporary Provisions are in force. -/
theorem no_additional_before_1991 : additionalOn ⟨1991, 4, 30⟩ = none := by check

/-! ## 1991-2005: seven amendments -/

/-- The first Additional Articles take effect on the same day the Temporary Provisions end. -/
theorem aa_1991 : additionalIdOn d1991 = "AA1991" := by check

/-- On 1 May 1991 exactly one instrument is in force: there is no gap and no overlap. -/
theorem one_instrument_1991 : (instrumentsOn d1991).map (·.id) = ["AA1991"] := by check

theorem aa_1992 : additionalIdOn d1992 = "AA1992" := by check
theorem aa_1994 : additionalIdOn d1994 = "AA1994" := by check
theorem aa_1997 : additionalIdOn d1997 = "AA1997" := by check
theorem aa_1999 : additionalIdOn d1999 = "AA1999" := by check
theorem aa_2000 : additionalIdOn d2000 = "AA2000" := by check
theorem aa_2005 : additionalIdOn d2005 = "AA2005" := by check

/-- The 2005 version is the one in force today. -/
theorem aa_today : additionalIdOn dToday = "AA2005" := by check

/-- 1991: 10 articles. 1992 adds Articles 11-18. Later versions are rewritten in full. -/
theorem aa_sizes : additionalVersions.map (·.articles.length) = [10, 18, 10, 11, 11, 11, 12] := by check

/-- The 1992 amendment keeps Articles 1-10 of 1991 unchanged and only adds Articles 11-18. -/
theorem aa_1992_keeps_1991 :
    (AA1992.articles.take 10).map (·.paras) = AA1991.articles.map (·.paras) := by check

/-- The 2005 amendment adds Article 12, on how to amend the constitution. -/
theorem aa_2005_adds_12 : additionalCount d2005 = 12 ∧ additionalCount ⟨2005, 6, 9⟩ = 11 := by check

/-! ## Interpretation No. 499 voids the 1999 amendment -/

/-- The 1999 amendment is in force from 15 September 1999. -/
theorem aa_1999_in_force : additionalIdOn ⟨2000, 3, 23⟩ = "AA1999" := by check

/-- From 24 March 2000 the 1999 amendment is void, and the 1997 version applies again. -/
theorem aa_499_restores_1997 : additionalIdOn d499 = "AA1997" := by check

/-- The 1997 version applies up to the day before the 2000 amendment. -/
theorem aa_1997_until_2000 : additionalIdOn ⟨2000, 4, 24⟩ = "AA1997" := by check

/-- The 1999 amendment is void on every later date. -/
theorem aa_1999_void_today : AA1999.voidOn dToday = true := by check

/-- No other version is void. -/
theorem only_1999_void : (additionalVersions.filter (·.voidOn dToday)).map (·.id) = ["AA1999"] := by check

/-- While it was in force, the 1999 amendment extended the term of the third National Assembly
to the end of the fourth Legislative Yuan (the change that No. 499 held invalid). -/
theorem aa_1999_extension :
    additionalSays d1999 1 zh!"第三屆國民大會代表任期至第四屆立法委員任期屆滿之日止" := by check

/-- After No. 499 that extension is no longer in the text in force. -/
theorem aa_1999_extension_gone :
    additionalAnySays d499 zh!"第三屆國民大會代表任期至第四屆立法委員任期屆滿之日止" = false := by check

end TaiwanLaw.Statements
