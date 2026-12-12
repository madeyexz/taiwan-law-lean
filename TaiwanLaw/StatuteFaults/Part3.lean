-- Written by scripts/statutes.py from the Laws & Regulations Database. Do not edit.
import TaiwanLaw.StatuteFaults.Data

set_option maxRecDepth 100000

namespace TaiwanLaw.Statutes

/-- Lean reads the same paragraphs, items and sub-items from 《戒嚴時期人民受損權利回復條例》 as the script. -/
theorem parse_A0000007 : law_A0000007.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中央研究院研究所組織規程》 as the script. -/
theorem parse_A0010019 : law_A0010019.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((19, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行政法院組織法》 as the script. -/
theorem parse_A0010055 : law_A0010055.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((10, 0), false, [[], [], [], [], [], []]), ((17, 0), false, [[]]), ((18, 0), false, [[]]), ((23, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國民大會創制複決兩權行使辦法》 as the script. -/
theorem parse_A0020015 : law_A0020015.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《司法院及所屬機關公務員辦公時數規則》 as the script. -/
theorem parse_A0020206 : law_A0020206.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《離島建設條例》 as the script. -/
theorem parse_A0030121 : law_A0030121.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[], [], [], [], [], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《憲法訴訟法》 as the script. -/
theorem parse_A0030159 : law_A0030159.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《司法院法官遴選委員會法官代表票選辦法》 as the script. -/
theorem parse_A0030253 : law_A0030253.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《外國專業人才延攬及僱用法》 as the script. -/
theorem parse_A0030295 : law_A0030295.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0, 5]]), ((14, 0), false, [[]]), ((16, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《民事訴訟法》 as the script. -/
theorem parse_B0010001 : law_B0010001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((69, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《未繼承登記不動產辦理強制執行聯繫辦法》 as the script. -/
theorem parse_B0010024 : law_B0010024.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中華民國刑法》 as the script. -/
theorem parse_C0000001 : law_C0000001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((38, 0), false, [[], [], [], []]), ((56, 0), false, [[]]), ((63, 0), false, [[]]), ((97, 0), false, [[]]), ((183, 0), false, [[], [], []]), ((184, 0), false, [[], [], [], []]), ((189, 0), false, [[], [], [], []]), ((223, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中華民國六十年罪犯減刑條例》 as the script. -/
theorem parse_C0010006 : law_C0010006.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中華民國八十年罪犯減刑條例》 as the script. -/
theorem parse_C0010018 : law_C0010018.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]), ((4, 0), false, [[0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行政院原住民族委員會文化園區管理局組織條例》 as the script. -/
theorem parse_D0000128 : law_D0000128.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公職人員選舉罷免法施行細則》 as the script. -/
theorem parse_D0020011 : law_D0020011.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((22, 0), false, [[0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國籍法》 as the script. -/
theorem parse_D0030001 : law_D0030001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((12, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《少年安置輔導之福利及教養機構設置管理辦法》 as the script. -/
theorem parse_D0050036 : law_D0050036.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國民年金保險基金管理運用及監督辦法》 as the script. -/
theorem parse_D0050164 : law_D0050164.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《土地法》 as the script. -/
theorem parse_D0060001 : law_D0060001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((30, 0), false, [[]]), ((33, 0), false, [[]]), ((34, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《農地重劃條例施行細則》 as the script. -/
theorem parse_D0060021 : law_D0060021.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((28, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國土測繪法》 as the script. -/
theorem parse_D0060090 : law_D0060090.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《都市更新條例》 as the script. -/
theorem parse_D0070008 : law_D0070008.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0]]), ((34, 0), false, [[3, 2, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《營造業法》 as the script. -/
theorem parse_D0070110 : law_D0070110.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《建築物昇降設備設置及檢查管理辦法》 as the script. -/
theorem parse_D0070147 : law_D0070147.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《自衛槍枝徵借辦法》 as the script. -/
theorem parse_D0080039 : law_D0080039.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《駐衛警察人員退職補償金發給辦法》 as the script. -/
theorem parse_D0080104 : law_D0080104.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《就業金卡與就業 PASS 卡及創業家簽證規費收費標準》 as the script. -/
theorem parse_D0080205 : law_D0080205.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[2, 2, 2], [], [0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《各類場所消防安全設備設置標準》 as the script. -/
theorem parse_D0120029 : law_D0120029.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((17, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0], [], []]), ((19, 0), false, [[0, 0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《臺灣地區光復初期隨國軍赴大陸地區作戰人員撫慰金發給辦法》 as the script. -/
theorem parse_F0030016 : law_F0030016.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《現役軍人營區在職專班招生辦法》 as the script. -/
theorem parse_F0080018 : law_F0080018.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《戒嚴時期不當叛亂暨匪諜審判案件受裁判者補償金核發標準》 as the script. -/
theorem parse_F0120019 : law_F0120019.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((10, 0), false, [[], [0, 0, 0]]), ((11, 1), false, [[0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國庫法施行細則》 as the script. -/
theorem parse_G0320004 : law_G0320004.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((16, 0), false, [[0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《稅捐稽徵法》 as the script. -/
theorem parse_G0340001 : law_G0340001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 1), false, [[], [0, 0, 0, 0, 0], [0, 0], [], [0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《財務罰鍰處理暫行條例》 as the script. -/
theorem parse_G0340023 : law_G0340023.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《土地稅法施行細則》 as the script. -/
theorem parse_G0340097 : law_G0340097.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((10, 0), false, [[0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《適用所得稅協定查核準則》 as the script. -/
theorem parse_G0340125 : law_G0340125.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《購買電冰箱冷暖氣機除濕機退還減徵貨物稅稅額辦法》 as the script. -/
theorem parse_G0340153 : law_G0340153.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《關務人員職期調任互調或輪調辦法》 as the script. -/
theorem parse_G0350040 : law_G0350040.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《臺灣省有財產所有權移轉國有及管理機關變更登記作業辦法》 as the script. -/
theorem parse_G0370020 : law_G0370020.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]]), ((18, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《信用卡業務機構管理辦法》 as the script. -/
theorem parse_G0380055 : law_G0380055.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 7, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《金融資產證券化條例》 as the script. -/
theorem parse_G0380122 : law_G0380122.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0], []]), ((61, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《境外結構型商品管理規則》 as the script. -/
theorem parse_G0380212 : law_G0380212.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]]), ((12, 0), false, [[0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《專營電子支付機構負責人資格條件兼職限制及其他應遵行事項準則》 as the script. -/
theorem parse_G0380270 : law_G0380270.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《財團法人保險安定基金組織及管理辦法》 as the script. -/
theorem parse_G0390054 : law_G0390054.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《外國發行人募集與發行有價證券處理準則》 as the script. -/
theorem parse_G0400029 : law_G0400029.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《期貨經理事業設置標準》 as the script. -/
theorem parse_G0400114 : law_G0400114.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[0, 0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《證券業辦理外匯業務管理辦法》 as the script. -/
theorem parse_G0450015 : law_G0450015.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((47, 0), false, [[], [0, 0, 0, 0, 0, 2], [0, 0, 0], [], [0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《各級學校藝術推廣教育實施辦法》 as the script. -/
theorem parse_H0020043 : law_H0020043.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《幼兒教育及照顧法》 as the script. -/
theorem parse_H0070031 : law_H0070031.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((21, 0), false, [[], []]), ((48, 0), false, [[], [], [], []]), ((63, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公立高級中等以下學校委託私人辦理實驗教育條例》 as the script. -/
theorem parse_H0070062 : law_H0070062.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((14, 0), false, [[], [], []]), ((16, 0), false, [[], [], [0, 0], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《教保相關人員違法事件調查處理辦法》 as the script. -/
theorem parse_H0070087 : law_H0070087.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((20, 0), false, [[0, 2, 2, 2, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《外國學生來臺就學辦法》 as the script. -/
theorem parse_H0110001 : law_H0110001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((19, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《現職公立學校職員改任換敘辦法》 as the script. -/
theorem parse_H0150020 : law_H0150020.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公立學校退休教職員一次退休金及養老給付優惠存款辦法（107.06.29訂定）》 as the script. -/
theorem parse_H0150054 : law_H0150054.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《九二一地震災區歷史建築補助獎勵辦法》 as the script. -/
theorem parse_H0170025 : law_H0170025.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《文化部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法》 as the script. -/
theorem parse_H0170156 : law_H0170156.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《律師法》 as the script. -/
theorem parse_I0020006 : law_I0020006.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[], [0, 0], []]), ((7, 0), false, [[]]), ((9, 0), false, [[], [0, 0], [], [0, 0], [], []]), ((44, 0), false, [[]]), ((116, 0), false, [[0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《資恐防制法》 as the script. -/
theorem parse_I0030047 : law_I0030047.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0, 0], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行刑累進處遇條例施行細則》 as the script. -/
theorem parse_I0040004 : law_I0040004.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《少年矯正學校學生學籍管理辦法》 as the script. -/
theorem parse_I0040046 : law_I0040046.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《個人資料保護法》 as the script. -/
theorem parse_I0050021 : law_I0050021.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0]]), ((19, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0], []]), ((20, 0), false, [[0, 0, 0, 0, 0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《電業法》 as the script. -/
theorem parse_J0030011 : law_J0030011.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]), ((75, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《產業園區污水下水道系統廢污水處理及排放改善輔導辦法》 as the script. -/
theorem parse_J0030072 : law_J0030072.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公司或有限合夥事業研究發展支出適用投資抵減辦法》 as the script. -/
theorem parse_J0030113 : law_J0030113.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《特定工廠登記辦法》 as the script. -/
theorem parse_J0030152 : law_J0030152.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((18, 0), false, [[], [0, 2, 0], [], [], [], []]), ((20, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《產業創新條例》 as the script. -/
theorem parse_J0040051 : law_J0040051.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[]]), ((8, 0), false, [[], []]), ((23, 1), false, [[0, 0, 0, 0, 0], [], [], [], [], [], [], [], [], [0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《專利審查官資格條例》 as the script. -/
theorem parse_J0070009 : law_J0070009.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0]]), ((4, 0), false, [[0, 0, 0], []]), ((5, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公司法》 as the script. -/
theorem parse_J0080001 : law_J0080001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((156, 0), false, [[], [], [], [], []]), ((163, 0), false, [[]]), ((176, 0), false, [[]]), ((278, 0), false, [[]]), ((419, 0), false, [[]]), ((420, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《鹽務人事規則》 as the script. -/
theorem parse_J0120023 : law_J0120023.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((30, 0), false, [[0, 0, 0, 0], []]), ((66, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公營事業移轉民營條例施行細則》 as the script. -/
theorem parse_J0120045 : law_J0120045.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((19, 0), false, [[0, 0, 0, 0, 0], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《再生能源發電設備設置管理辦法》 as the script. -/
theorem parse_J0130041 : law_J0130041.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((16, 0), false, [[], [], [0, 0], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《加氫站銷售氫燃料經營許可管理辦法》 as the script. -/
theorem parse_J0130098 : law_J0130098.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((10, 0), false, [[0, 0, 0, 0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《經濟部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法》 as the script. -/
theorem parse_J0140018 : law_J0140018.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《放射性物質安全運送規則》 as the script. -/
theorem parse_J0160005 : law_J0160005.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((30, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《核子事故緊急應變法》 as the script. -/
theorem parse_J0160056 : law_J0160056.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部民用航空局民航人員訓練所組織條例》 as the script. -/
theorem parse_K0000057 : law_K0000057.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部基隆港務局船舶機械修造工廠組織條例》 as the script. -/
theorem parse_K0000066 : law_K0000066.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺中港務局棧埠管理處組織條例》 as the script. -/
theorem parse_K0000071 : law_K0000071.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部高雄港務局船舶機械修造工廠組織條例》 as the script. -/
theorem parse_K0000076 : law_K0000076.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部花蓮港務局港埠工程處組織條例》 as the script. -/
theorem parse_K0000081 : law_K0000081.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部高雄港務局辦事細則》 as the script. -/
theorem parse_K0010035 : law_K0010035.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺灣鐵路管理局綜合調度所辦事細則》 as the script. -/
theorem parse_K0010074 : law_K0010074.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺灣鐵路管理局嘉義工務段辦事細則》 as the script. -/
theorem parse_K0010094 : law_K0010094.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺灣鐵路管理局工務養護總隊辦事細則》 as the script. -/
theorem parse_K0010098 : law_K0010098.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法》 as the script. -/
theorem parse_K0020068 : law_K0020068.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《重大鐵道事故調查作業處理規則》 as the script. -/
theorem parse_K0030023 : law_K0030023.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《道路交通安全規則》 as the script. -/
theorem parse_K0040013 : law_K0040013.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((50, 0), false, [[], [], [], [], [], [], [0, 0, 0, 0, 0, 0, 0]]), ((83, 0), false, [[0, 0, 0, 0], [], [0, 0, 0], [], [0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《工業科學醫療用電波輻射性電機管理辦法》 as the script. -/
theorem parse_K0060014 : law_K0060014.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《電信事業網路互連管理辦法》 as the script. -/
theorem parse_K0060029 : law_K0060029.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《學術試驗無線電臺管理辦法》 as the script. -/
theorem parse_K0060037 : law_K0060037.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((17, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《固定通信業務管理規則》 as the script. -/
theorem parse_K0060050 : law_K0060050.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]), ((44, 0), false, [[], [], []]), ((56, 0), false, [[]]), ((57, 0), false, [[]]), ((73, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行動寬頻業務管理規則》 as the script. -/
theorem parse_K0060091 : law_K0060091.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((54, 0), false, [[]]), ((62, 0), false, [[]]), ((64, 0), false, [[]]), ((80, 0), false, [[], []]), ((85, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《電信事業用戶查詢通信紀錄及帳務紀錄作業辦法》 as the script. -/
theorem parse_K0060125 : law_K0060125.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《船舶法》 as the script. -/
theorem parse_K0070004 : law_K0070004.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[]]), ((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0]]), ((17, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《化學液體船構造與設備規則》 as the script. -/
theorem parse_K0070036 : law_K0070036.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[3, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《商港法》 as the script. -/
theorem parse_K0080001 : law_K0080001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((30, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《民用航空運輸業管理規則》 as the script. -/
theorem parse_K0090003 : law_K0090003.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部民用航空局及所屬改制機場公司之航空站隨同轉調繼續任用人員人事管理辦法》 as the script. -/
theorem parse_K0090073 : law_K0090073.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《發展觀光條例裁罰標準》 as the script. -/
theorem parse_K0110026 : law_K0110026.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《大眾捷運系統兩側禁建限建辦法》 as the script. -/
theorem parse_K0120007 : law_K0120007.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((20, 0), false, [[], [0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《精神衛生法》 as the script. -/
theorem parse_L0020030 : law_L0020030.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((42, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《醫事放射師法》 as the script. -/
theorem parse_L0020089 : law_L0020089.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((22, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《聽力師法》 as the script. -/
theorem parse_L0020149 : law_L0020149.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((32, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《醫療事故預防及爭議處理法》 as the script. -/
theorem parse_L0020227 : law_L0020227.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《藥物樣品贈品管理辦法》 as the script. -/
theorem parse_L0030005 : law_L0030005.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((16, 0), false, [[], [0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《藥物優良製造準則》 as the script. -/
theorem parse_L0030073 : law_L0030073.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((62, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《承租公有或國營事業土地種植中藥藥用植物獎勵及租賃期限保障辦法》 as the script. -/
theorem parse_L0030134 : law_L0030134.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((14, 0), false, [[0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《餐館業事業廢棄物再利用管理辦法》 as the script. -/
theorem parse_L0040136 : law_L0040136.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《菸害防制法》 as the script. -/
theorem parse_L0070021 : law_L0070021.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((34, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《農業部執行疫後強化農業韌性及農漁民協助措施辦法》 as the script. -/
theorem parse_M0020038 : law_M0020038.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《漁港法》 as the script. -/
theorem parse_M0050010 : law_M0050010.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 3]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《境外僱用非我國籍船員許可及管理辦法》 as the script. -/
theorem parse_M0050061 : law_M0050061.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((34, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《動物保護講習辦法》 as the script. -/
theorem parse_M0060086 : law_M0060086.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《農會總幹事遴選辦法》 as the script. -/
theorem parse_M0090010 : law_M0090010.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((17, 0), false, [[0, 0, 5, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《農藥管理法》 as the script. -/
theorem parse_M0140012 : law_M0140012.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[0, 4, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《勞工退休金條例施行細則》 as the script. -/
theorem parse_N0030021 : law_N0030021.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((37, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《機械類產品型式驗證實施及監督管理辦法》 as the script. -/
theorem parse_N0060062 : law_N0060062.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 4, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《取得華僑身分香港澳門居民聘僱及管理辦法》 as the script. -/
theorem parse_N0090008 : law_N0090008.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《空氣污染防制法》 as the script. -/
theorem parse_O0020001 : law_O0020001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公私場所固定污染源空氣污染物排放量申報管理辦法》 as the script. -/
theorem parse_O0020066 : law_O0020066.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[], [0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《餐飲業空氣污染防制設施管理辦法》 as the script. -/
theorem parse_O0020127 : law_O0020127.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《氫氟碳化物管理辦法》 as the script. -/
theorem parse_O0020141 : law_O0020141.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《廢棄物清理法》 as the script. -/
theorem parse_O0050001 : law_O0050001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[]]), ((16, 0), false, [[], [], []]), ((61, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《資源循環推動法》 as the script. -/
theorem parse_O0050049 : law_O0050049.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《環境用藥管理法》 as the script. -/
theorem parse_O0060001 : law_O0060001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[3, 0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《有線廣播電視法》 as the script. -/
theorem parse_P0050008 : law_P0050008.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[], [], [], [], [], [], [], [], []]), ((70, 0), false, [[0, 0, 0, 0]]), ((72, 0), false, [[0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《臺灣地區與大陸地區人民關係條例》 as the script. -/
theorem parse_Q0010001 : law_Q0010001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《臺灣地區與大陸地區貿易許可辦法》 as the script. -/
theorem parse_Q0040002 : law_Q0040002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《專門職業及技術人員高等考試民間之公證人考試規則》 as the script. -/
theorem parse_R0040042 : law_R0040042.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[2, 6], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《專門職業及技術人員高等考試不動產估價師考試規則》 as the script. -/
theorem parse_R0040060 : law_R0040060.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[1, 6], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《警察人員人事條例》 as the script. -/
theorem parse_S0020005 : law_S0020005.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((13, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通事業人員員級晉升高員級資位訓練辦法》 as the script. -/
theorem parse_S0020040 : law_S0020040.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((19, 0), false, [[], [0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公務人員俸給法》 as the script. -/
theorem parse_S0030001 : law_S0030001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公務人員考績法》 as the script. -/
theorem parse_S0040001 : law_S0040001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((12, 0), false, [[], [0, 0], [], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《政務人員退職撫卹條例》 as the script. -/
theorem parse_S0080016 : law_S0080016.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0], [0, 0], [0, 0, 0, 0, 0]]), ((10, 0), false, [[0, 0, 0], []]), ((11, 0), false, [[], [], [], []]), ((19, 0), false, [[], [0, 0, 2], [0, 0], [], [], [], [], [], []]), ((23, 0), false, [[], []]), ((27, 0), false, [[], [0, 0, 0, 2, 0]]), ((28, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《政務人員退職撫卹條例施行細則》 as the script. -/
theorem parse_S0080020 : law_S0080020.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0, 0], []]), ((8, 0), false, [[0, 0], [], [], []]), ((9, 0), false, [[], [0, 0], [2, 0, 0, 0, 0], [0, 0, 0, 0], []]), ((27, 0), false, [[], [], []]), ((28, 0), false, [[], [0, 0]]), ((38, 0), false, [[0, 0, 0], [], [], []]), ((42, 0), false, [[], [], [], []]), ((55, 0), false, [[0, 0, 0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《法官退養金給與辦法》 as the script. -/
theorem parse_S0080032 : law_S0080032.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[], [], [], [], []]), ((7, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公務人員遺族照護辦法》 as the script. -/
theorem parse_S0090003 : law_S0090003.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行政院功能業務與組織調整暫行條例施行期間各機關依組織法規聘任人員權益保障處理辦法》 as the script. -/
theorem parse_S0110041 : law_S0110041.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0], [], []]), ((5, 0), false, [[], [], [], [], [], [], []])] := by decide +kernel

/-- 立法院組織法 第 33-2 條：《公務人員退休法》已廢止 -/
theorem f_6e1da3b119 : proved .repealedLaw [(law_S0080001, .para 4 0 1)] = true := by decide +kernel

/-- 國民大會同意權行使法 第 2 條：《中華民國憲法增修條文》沒有第 13 條 -/
theorem f_77b973701f : proved .noArticle [(law_A0000002, .para 13 0 1)] = true := by decide +kernel

/-- 國民大會同意權行使法 第 2 條：《中華民國憲法增修條文》沒有第 15 條 -/
theorem f_a3e6b5970f : proved .noArticle [(law_A0000002, .para 15 0 2)] = true := by decide +kernel

/-- 證人保護法 第 2 條：《公職人員選舉罷免法》沒有第 90-1 條 -/
theorem f_4558422416 : proved .noArticle [(law_D0020010, .art 90 1 false)] = true := by decide +kernel

/-- 證人保護法 第 2 條：《公職人員選舉罷免法》沒有第 91-1 條 -/
theorem f_b2de5c7780 : proved .noArticle [(law_D0020010, .para 91 1 1)] = true := by decide +kernel

/-- 民法 第 1053 條：《民法》第 1052-1 條沒有分款，沒有第 2 款 -/
theorem f_1b75e27d97 : proved .noItem [(law_B0000001, .item 1052 1 1 2), (law_B0000001, .item 1052 1 1 2), (law_B0000001, .item 1052 1 1 2)] = true := by decide +kernel

/-- 中華民國六十年罪犯減刑條例 第 2 條：《懲治叛亂條例》已廢止 -/
theorem f_8aa708269b : proved .repealedLaw [(law_C0000010, .art 7 0 true)] = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_f05beb7e48 : proved .repealedLaw [(law_C0000005, .art 2 0 false)] = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 4 條：《懲治叛亂條例》已廢止 -/
theorem f_6ba75aaa38 : proved .repealedLaw [(law_C0000010, .art 2 0 true)] = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_a53abf1370 : proved .repealedLaw [(law_C0000005, .para 2 0 3)] = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 3 條：《懲治叛亂條例》已廢止 -/
theorem f_3671fbfec3 : proved .repealedLaw [(law_C0000010, .art 2 0 false)] = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 3 條：《中華民國刑法》第 223 條已刪除 -/
theorem f_59080857f9 : proved .deletedArticle [(law_C0000001, .art 223 0 false)] = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_65e24ea497 : proved .repealedLaw [(law_C0000005, .para 2 0 2)] = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 4 條：《陸海空軍刑法》沒有第 84 條 -/
theorem f_7c2d35a66a : proved .noArticle [(law_F0120001, .art 84 0 false)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_ae270b3944 : proved .repealedLaw [(law_C0000005, .art 3 0 false)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_213e69ed0f : proved .repealedLaw [(law_C0000005, .para 4 0 1)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《妨害國家總動員懲罰暫行條例》已廢止 -/
theorem f_5522c03eac : proved .repealedLaw [(law_C0000004, .art 5 0 false)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《陸海空軍刑法》沒有第 84 條 -/
theorem f_b894bd6923 : proved .noArticle [(law_F0120001, .art 84 0 false)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_a65dd05af4 : proved .repealedLaw [(law_C0000005, .para 5 0 2)] = true := by decide +kernel

/-- 戒治處分執行條例 第 6 條：《兒童福利法》已廢止 -/
theorem f_5a2d639553 : proved .repealedLaw [(law_D0050002, .para 17 0 1)] = true := by decide +kernel

/-- 身心障礙者權益保障法 第 52-1 條：前項，但前面沒有 -/
theorem f_186b43ecc2 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 土地法施行法 第 41 條：《土地法》第 33 條已刪除 -/
theorem f_aad4a3cb2f : proved .deletedArticle [(law_D0060001, .art 33 0 false)] = true := by decide +kernel

/-- 陸海空軍軍官士官服役條例 第 24 條：《國家安全法》沒有第 5-1 條 -/
theorem f_e67f5714d0 : proved .noArticle [(law_A0030028, .art 5 1 false)] = true := by decide +kernel

/-- 關務人員人事條例 第 5 條：《公務人員任用法》第 17 條第 3 項沒有分款，沒有第 2 款 -/
theorem f_c17b8c50c6 : proved .noItem [(law_S0020001, .item 17 0 3 2)] = true := by decide +kernel

/-- 存款保險條例 第 34 條：《銀行法》第 60 條已刪除 -/
theorem f_ac4a6d1065 : proved .deletedArticle [(law_G0380001, .art 60 0 false)] = true := by decide +kernel

/-- 信用合作社法 第 33 條：《公司法》第 420 條已刪除 -/
theorem f_0a9ef4858f : proved .deletedArticle [(law_J0080001, .para 420 0 1)] = true := by decide +kernel

/-- 金融控股公司法 第 26 條：《公司法》第 156 條只有 5 項，沒有第 6 項 -/
theorem f_f4ffb69675 : proved .noParagraph [(law_J0080001, .para 156 0 6)] = true := by decide +kernel

/-- 行政院金融重建基金設置及管理條例 第 10 條：《金融機構合併法》沒有第 17 條 -/
theorem f_bc48befc5d : proved .noArticle [(law_G0380098, .art 17 0 false)] = true := by decide +kernel

/-- 證券交易法 第 28-3 條：《公司法》第 278 條已刪除 -/
theorem f_e9fe93495a : proved .deletedArticle [(law_J0080001, .art 278 0 false)] = true := by decide +kernel

/-- 強迫入學條例 第 1 條：《國民教育法》第 2 條只有 1 項，沒有第 2 項 -/
theorem f_5554492e6a : proved .noParagraph [(law_H0070001, .para 2 0 2)] = true := by decide +kernel

/-- 保安處分執行法 第 85 條：《違警罰法》已廢止 -/
theorem f_923eefe10f : proved .repealedLaw [(law_D0080077, .art 54 0 false)] = true := by decide +kernel

/-- 經濟部中小企業處組織條例 第 1 條：《經濟部組織法》沒有第 12 條 -/
theorem f_23fe994f44 : proved .noArticle [(law_J0000001, .art 12 0 false)] = true := by decide +kernel

/-- 外國人投資條例 第 16 條：《礦業法》第 5 條只有 1 項，沒有第 3 項 -/
theorem f_6f29e77bd4 : proved .noParagraph [(law_J0020001, .para 5 0 3)] = true := by decide +kernel

/-- 專利審查官資格條例 第 3 條：《技術人員任用條例》已廢止 -/
theorem f_89ca735ce4 : proved .repealedLaw [(law_S0020029, .art 5 0 false)] = true := by decide +kernel

/-- 交通部民用航空局組織條例 第 1 條：《交通部組織法》沒有第 14 條 -/
theorem f_a2632252c7 : proved .noArticle [(law_K0000001, .art 14 0 false)] = true := by decide +kernel

/-- 交通部基隆港務局棧埠管理處組織條例 第 1 條：《交通部基隆港務局組織條例》已廢止 -/
theorem f_58d1488d72 : proved .repealedLaw [(law_K0000063, .art 15 0 false)] = true := by decide +kernel

/-- 交通部基隆港務局蘇澳港分局組織條例 第 1 條：《交通部基隆港務局組織條例》已廢止 -/
theorem f_86e123aa78 : proved .repealedLaw [(law_K0000063, .art 15 0 false)] = true := by decide +kernel

/-- 交通部臺中港務局船舶機械修造工廠組織條例 第 1 條：《交通部臺中港務局組織條例》已廢止 -/
theorem f_4064d1c96d : proved .repealedLaw [(law_K0000070, .art 15 0 false)] = true := by decide +kernel

/-- 交通部高雄港務局安平港分局組織條例 第 1 條：《交通部高雄港務局組織條例》已廢止 -/
theorem f_21ba0ea782 : proved .repealedLaw [(law_K0000074, .art 15 0 false)] = true := by decide +kernel

/-- 獎勵民間參與交通建設條例 第 26 條：《銀行法》第 84 條已刪除 -/
theorem f_d73ffbc8ca : proved .deletedArticle [(law_G0380001, .art 84 0 false)] = true := by decide +kernel

/-- 有線廣播電視法 第 56 條：《有線廣播電視法》第 70 條只有 4 款，沒有第 5 款 -/
theorem f_10d7bb6947 : proved .noItem [(law_P0050008, .item 70 0 1 5)] = true := by decide +kernel

/-- 金融資產證券化條例 第 61 條：《金融資產證券化條例》第 61 條只有 1 項，沒有第 7 項 -/
theorem f_e5a8e919c6 : proved .noParagraph [(law_G0380122, .para 61 0 7)] = true := by decide +kernel

/-- 法律扶助法 第 34 條：《行政訴訟法》第 241-1 條已刪除 -/
theorem f_0933ad8316 : proved .deletedArticle [(law_A0030154, .art 241 1 false)] = true := by decide +kernel

/-- 政務人員退職撫卹條例 第 23 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem f_828d58b067 : proved .repealedLaw [(law_S0080004, .para 17 0 6)] = true := by decide +kernel

/-- 中華民國九十六年罪犯減刑條例 第 3 條：《公職人員選舉罷免法》沒有第 87-2 條 -/
theorem f_0dfcb733b8 : proved .noArticle [(law_D0020010, .art 87 2 false)] = true := by decide +kernel

/-- 中華民國九十六年罪犯減刑條例 第 3 條：《公職人員選舉罷免法》沒有第 90-1 條 -/
theorem f_f12c312b97 : proved .noArticle [(law_D0020010, .art 90 1 false)] = true := by decide +kernel

/-- 中華民國九十六年罪犯減刑條例 第 3 條：《公職人員選舉罷免法》沒有第 90-2 條 -/
theorem f_04f86235c2 : proved .noArticle [(law_D0020010, .para 90 2 2)] = true := by decide +kernel

/-- 行政院功能業務與組織調整條例 第 11 條：《公務人員退休法》已廢止 -/
theorem f_67417f7766 : proved .repealedLaw [(law_S0080001, .art 4 0 false)] = true := by decide +kernel

/-- 產業創新條例 第 64 條：《商港法》第 30 條只有 1 項，沒有第 3 項 -/
theorem f_634af2b1d9 : proved .noParagraph [(law_K0080001, .para 30 0 3)] = true := by decide +kernel

/-- 幼兒教育及照顧法 第 25 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_6fb296b756 : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 幼兒教育及照顧法 第 25 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_7ac50fe316 : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 幼兒教育及照顧法 第 25 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_43ae6e6b1c : proved .noArticle [(law_H0080067, .para 27 1 7)] = true := by decide +kernel

/-- 公立高級中等以下學校委託私人辦理實驗教育條例 第 5 條：《國民教育法》第 5 條只有 1 項，沒有第 3 項 -/
theorem f_82ce7611de : proved .noParagraph [(law_H0070001, .para 5 0 3)] = true := by decide +kernel

/-- 資恐防制法 第 8 條：《中華民國刑法》第 184 條只有 4 項，沒有第 5 項 -/
theorem f_dd1561f55f : proved .noParagraph [(law_C0000001, .para 184 0 5), (law_I0030047, .para 184 0 5)] = true := by decide +kernel

/-- 教保服務人員條例 第 14 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_e928ba92b8 : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 教保服務人員條例 第 14 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_183ea4fe47 : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 金融科技發展與創新實驗條例 第 26 條：《電子票證發行管理條例》已廢止 -/
theorem f_f88a2636ec : proved .repealedLaw [(law_G0380207, .para 30 0 1)] = true := by decide +kernel

/-- 金融科技發展與創新實驗條例 第 26 條：《電子票證發行管理條例》已廢止 -/
theorem f_213a076ecc : proved .repealedLaw [(law_G0380207, .art 4 0 false)] = true := by decide +kernel

/-- 國防產業發展條例 第 6 條：《國家安全法》沒有第 5-1 條 -/
theorem f_3dccbd3321 : proved .noArticle [(law_A0030028, .para 5 1 2)] = true := by decide +kernel

/-- 國民大會代表互選議長副議長辦法 第 1 條：《中華民國憲法增修條文》第 1 條只有 2 項，沒有第 7 項 -/
theorem f_6bff789a4c : proved .noParagraph [(law_A0000002, .para 1 0 7)] = true := by decide +kernel

/-- 國民大會補選副總統辦法 第 1 條：《中華民國憲法增修條文》第 1 條只有 2 項，沒有第 8 項 -/
theorem f_d4fa58cfd6 : proved .noParagraph [(law_A0000002, .para 1 0 8)] = true := by decide +kernel

/-- 中央研究院院士選舉辦法 第 5 條：前項，但前面沒有 -/
theorem f_579e4c017a : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 各級行政法院法官在職訓練及職前訓練辦法 第 1 條：《行政法院組織法》第 17 條已刪除 -/
theorem f_b1fb5edfe6 : proved .deletedArticle [(law_A0010055, .para 17 0 2)] = true := by decide +kernel

/-- 各級行政法院法官在職訓練及職前訓練辦法 第 1 條：《行政法院組織法》第 18 條已刪除 -/
theorem f_214d5ea31c : proved .deletedArticle [(law_A0010055, .para 18 0 3)] = true := by decide +kernel

/-- 提存法施行細則 第 30 條：《提存法施行細則》第 30 條第 1 項只有 4 款，沒有第 8 款 -/
theorem f_d2f67f9037 : proved .noItem [(law_B0010013, .item 30 0 1 8), (law_B0010013, .item 30 0 1 8), (law_B0010013, .item 30 0 2 8), (law_B0010013, .item 30 0 3 8)] = true := by decide +kernel

/-- 內政部部務會報規則 第 1 條：《內政部處務規程》沒有第 25 條 -/
theorem f_9a299f2057 : proved .noArticle [(law_D0010001, .art 25 0 false)] = true := by decide +kernel

/-- 公職人員選舉罷免法施行細則：第 3 章之後是「第 五 章 選舉罷免訴訟」 -/
theorem f_1fa77cb7de : proved .chapterNumbering [({}, .chapter [(1, 1, false), (1, 2, false), (1, 3, false), (2, 1, false), (2, 2, false), (2, 3, false), (2, 4, false), (2, 5, false), (2, 6, false), (2, 7, false), (2, 8, false)] (1, 5, false))] = true := by decide +kernel

/-- 服兵役役男家屬生活扶助實施辦法 第 2 條：《服兵役役男家屬生活扶助實施辦法》第 2 條第 2 項只有 3 款，沒有第 4 款 -/
theorem f_742be1a5cd : proved .noItem [(law_D0040032, .item 2 0 2 4), (law_D0040032, .item 2 0 1 4), (law_D0040032, .item 2 0 2 4), (law_D0040032, .item 2 0 3 4), (law_D0040032, .item 2 0 4 4)] = true := by decide +kernel

/-- 非都市土地使用管制規則 第 31 條：《促進產業升級條例》已廢止 -/
theorem f_91d9fb9245 : proved .repealedLaw [(law_J0040016, .art 70 2 false)] = true := by decide +kernel

/-- 金門馬祖東沙南沙地區土地歸還或取得所有權登記審查辦法 第 4 條：《金門馬祖東沙南沙地區安全及輔導條例》已廢止 -/
theorem f_578b028833 : proved .repealedLaw [(law_F0070011, .para 14 1 1)] = true := by decide +kernel

/-- 金門馬祖東沙南沙地區土地歸還或取得所有權登記審查辦法 第 8 條：《金門馬祖東沙南沙地區安全及輔導條例》已廢止 -/
theorem f_8f49ee53ae : proved .repealedLaw [(law_F0070011, .para 14 1 1)] = true := by decide +kernel

/-- 建築技術規則建築設計施工編 第 100 條：《建築技術規則建築設計施工編》第 1 條第 1 項第 31 款沒有分目，沒有第 3 目 -/
theorem f_ee07fe2221 : proved .noSubitem [(law_D0070115, .sub 1 0 1 31 3)] = true := by decide +kernel

/-- 建築技術規則建築設計施工編 第 115 條：《建築技術規則建築設計施工編》第 115 條只有 3 款，沒有第 5 款 -/
theorem f_7390b2d2b6 : proved .noItem [(law_D0070115, .item 115 0 1 5), (law_D0070115, .item 115 0 1 5)] = true := by decide +kernel

/-- 建築技術規則建築設計施工編 第 297 條：《建築技術規則建築設計施工編》第 175 條已刪除 -/
theorem f_45d5358519 : proved .deletedArticle [(law_D0070115, .art 175 0 false)] = true := by decide +kernel

/-- 駐衛警察人員退職補償金發給辦法 第 6 條：《公務人員撫卹法》已廢止 -/
theorem f_5722ee38b8 : proved .repealedLaw [(law_S0090001, .art 8 0 false)] = true := by decide +kernel

/-- 各類場所消防安全設備設置標準 第 17 條：《各類場所消防安全設備設置標準》第 17 條第 1 項第 2 款沒有分目，沒有第 1 目 -/
theorem f_b26bc900d9 : proved .noSubitem [(law_D0120029, .sub 17 0 1 2 1)] = true := by decide +kernel

/-- 國軍退除役官兵輔導委員會所屬事業機構移轉民營從業人員權益補償辦法 第 2 條：《國軍退除役官兵輔導委員會所屬事業機構移轉民營從業人員權益補償辦法》沒有第 12 條 -/
theorem f_bf062f5c26 : proved .noArticle [(law_F0000033, .art 12 0 false)] = true := by decide +kernel

/-- 軍人一次卹金增發基數標準 第 2 條：《軍人撫卹條例》第 18 條沒有分款，沒有第 2 款 -/
theorem f_232346f7d0 : proved .noItem [(law_F0050003, .item 18 0 1 2)] = true := by decide +kernel

/-- 軍人一次卹金增發基數標準 第 5 條：《軍人撫卹條例》第 18 條沒有分款，沒有第 2 款 -/
theorem f_fc333dccb0 : proved .noItem [(law_F0050003, .item 18 0 1 2)] = true := by decide +kernel

/-- 所得稅法施行細則 第 8-4 條：《所得稅法》第 4 條第 1 項第 16 款沒有分目，沒有第 1 目 -/
theorem f_e027d4ced9 : proved .noSubitem [(law_G0340003, .sub 4 0 1 16 1)] = true := by decide +kernel

/-- 稅務違章案件減免處罰標準 第 13 條：《土地法》第 30 條已刪除 -/
theorem f_d323e79627 : proved .deletedArticle [(law_D0060001, .art 30 0 false)] = true := by decide +kernel

/-- 印花稅法施行細則 第 4 條：《印花稅法》第 5 條只有 5 款，沒有第 6 款 -/
theorem f_ba240e6bb3 : proved .noItem [(law_G0340091, .item 5 0 1 6)] = true := by decide +kernel

/-- 民間機構參與交通建設進口貨物免徵及分期繳納關稅辦法 第 6 條：《關稅法》沒有第 5-1 條 -/
theorem f_fd8169e61f : proved .noArticle [(law_G0350001, .art 5 1 false)] = true := by decide +kernel

/-- 外國金融機構與本國金融機構合併概括承受或概括讓與辦法 第 1 條：《金融機構合併法》沒有第 18 條 -/
theorem f_34a3ffcd58 : proved .noArticle [(law_G0380098, .para 18 0 4)] = true := by decide +kernel

/-- 財政部所屬公營事業移轉民營從業人員權益補償辦法 第 3 條：《財政部所屬公營事業移轉民營從業人員權益補償辦法》沒有第 17 條 -/
theorem f_35be0e73da : proved .noArticle [(law_G0390015, .art 17 0 false)] = true := by decide +kernel

/-- 保險業辦理國外投資管理辦法 第 13-3 條：《保險業辦理國外投資管理辦法》第 13-3 條只有 1 項，沒有第 11 項 -/
theorem f_dae3371328 : proved .noParagraph [(law_G0390020, .para 13 3 11)] = true := by decide +kernel

/-- 九二一地震災區國私有土地交換作業辦法 第 1 條：《九二一震災重建暫行條例》已廢止 -/
theorem f_ada49ac7ce : proved .repealedLaw [(law_A0030110, .art 36 0 false)] = true := by decide +kernel

/-- 九二一地震災區國私有土地交換作業辦法 第 13 條：《九二一震災重建暫行條例》已廢止 -/
theorem f_c765acff92 : proved .repealedLaw [(law_A0030110, .para 36 0 3)] = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 24 條：《商業銀行設立標準》第 11 條第 1 項只有 4 款，沒有第 11 款 -/
theorem f_12ca7d180e : proved .noItem [(law_G0380044, .item 11 0 1 11)] = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 25 條：《保險業管理辦法》已廢止 -/
theorem f_2f9a6e1754 : proved .repealedLaw [(law_G0390004, .art 3 0 false)] = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 25 條：《保險業管理辦法》已廢止 -/
theorem f_c4977cf9d9 : proved .repealedLaw [(law_G0390004, .art 21 0 false)] = true := by decide +kernel

/-- 期貨商設置標準 第 18 條：《期貨商設置標準》第 18 條只有 1 項，沒有第 2 項 -/
theorem f_30c8d07ca6 : proved .noParagraph [(law_G0400105, .para 18 0 2)] = true := by decide +kernel

/-- 九二一地震災區歷史建築修復工程採購辦法 第 1 條：《九二一震災重建暫行條例》已廢止 -/
theorem f_e108e7f5ce : proved .repealedLaw [(law_A0030110, .art 29 1 false)] = true := by decide +kernel

/-- 行政執行官甄審及訓練辦法 第 1 條：《法務部行政執行署組織條例》已廢止 -/
theorem f_da4d884902 : proved .repealedLaw [(law_I0000016, .art 14 0 false)] = true := by decide +kernel

/-- 行政執行官甄審及訓練辦法 第 3 條：《法務部行政執行署組織條例》已廢止 -/
theorem f_d01bf68429 : proved .repealedLaw [(law_I0000016, .item 14 0 1 1)] = true := by decide +kernel

/-- 仲裁機構組織與調解程序及費用規則 第 27 條：《民事訴訟費用法》已廢止 -/
theorem f_ad30193a8f : proved .repealedLaw [(law_B0010003, .art 4 0 true)] = true := by decide +kernel

/-- 少年輔育院學生接見規則 第 1 條：《少年輔育院條例》已廢止 -/
theorem f_01664b2704 : proved .repealedLaw [(law_I0040019, .art 44 0 false)] = true := by decide +kernel

/-- 保安處分累進處遇規程 第 18 條：《竊盜犯贓物犯保安處分條例》已廢止 -/
theorem f_3d750b3a5a : proved .repealedLaw [(law_I0030004, .art 5 0 false)] = true := by decide +kernel

/-- 醫院電腦處理個人資料登記管理辦法 第 6 條：《個人資料保護法施行細則》沒有第 36 條 -/
theorem f_66bc4309fd : proved .noArticle [(law_I0050022, .art 36 0 false)] = true := by decide +kernel

/-- 用戶用電設備裝置規則 第 179 條：《用戶用電設備裝置規則》第 179 條只有 2 款，沒有第 3 款 -/
theorem f_25bef5e58d : proved .noItem [(law_J0030018, .item 179 0 1 3), (law_J0030018, .item 179 0 1 3)] = true := by decide +kernel

/-- 用戶用電設備裝置規則 第 613 條：《用戶用電設備裝置規則》第 613 條第 3 項只有 2 款，沒有第 3 款 -/
theorem f_6780938f2a : proved .noItem [(law_J0030018, .item 613 0 3 3), (law_J0030018, .item 613 0 1 3), (law_J0030018, .item 613 0 2 3), (law_J0030018, .item 613 0 3 3)] = true := by decide +kernel

/-- 公營事業移轉民營條例施行細則 第 19 條：《公務人員退休法》已廢止 -/
theorem f_32e7ba27c4 : proved .repealedLaw [(law_S0080001, .art 6 0 false)] = true := by decide +kernel

/-- 營造業購置自動化設備或技術及防治污染設備或技術適用投資抵減辦法 第 8 條：《促進產業升級條例》已廢止 -/
theorem f_9d27e25614 : proved .repealedLaw [(law_J0040016, .art 10 0 false)] = true := by decide +kernel

/-- 鹽務人事規則 第 57 條：前項，但前面沒有 -/
theorem f_dc811b93ea : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 郵政總局軍郵總管理處組織規程 第 1 條：《交通部郵政總局組織法》已廢止 -/
theorem f_c11f389c9a : proved .repealedLaw [(law_K0000006, .art 16 0 false)] = true := by decide +kernel

/-- 鐵路立體交叉及平交道防護設施設置標準與費用分擔規則 第 1 條：《鐵路法》第 74 條已刪除 -/
theorem f_110785fff5 : proved .deletedArticle [(law_K0030001, .art 74 0 false)] = true := by decide +kernel

/-- 汽車運輸業管理規則 第 98 條：《汽車運輸業管理規則》第 98 條第 2 項沒有分款，沒有第 3 款 -/
theorem f_563356b486 : proved .noItem [(law_K0040003, .item 98 0 2 3), (law_K0040003, .item 98 0 1 3), (law_K0040003, .item 98 0 2 3), (law_K0040003, .item 98 0 3 3)] = true := by decide +kernel

/-- 道路交通安全規則 第 75 條：《道路交通管理處罰條例》第 50 條只有 1 項，沒有第 6 項 -/
theorem f_6da201cc09 : proved .noParagraph [(law_K0040012, .item 50 0 6 4), (law_K0040013, .item 50 0 6 4)] = true := by decide +kernel

/-- 電視增力機變頻機及社區共同天線電視設備設立辦法 第 5 條：《電視增力機變頻機及社區共同天線電視設備設立辦法》第 5 條只有 5 項，沒有第 8 項 -/
theorem f_1f31fa9215 : proved .noParagraph [(law_K0060016, .para 5 0 8)] = true := by decide +kernel

/-- 衛星通信業務管理規則 第 42 條：《電波監理業務管理辦法》已廢止 -/
theorem f_47a51b10f0 : proved .repealedLaw [(law_K0060013, .art 19 0 false)] = true := by decide +kernel

/-- 船舶設備規則 第 212 條：《海水污染管理規則》已廢止 -/
theorem f_0376da6e33 : proved .repealedLaw [(law_K0080007, .art 37 0 false)] = true := by decide +kernel

/-- 船舶防火構造規則 第 29 條：《船舶防火構造規則》第 29 條只有 1 項，沒有第 2 項 -/
theorem f_60747b2493 : proved .noParagraph [(law_K0070035, .para 29 0 2)] = true := by decide +kernel

/-- 液化氣體船構造與設備規則 第 77 條：《船舶法》第 3 條只有 14 款，沒有第 35 款 -/
theorem f_a8844ed6dd : proved .noItem [(law_K0070004, .sub 3 0 1 35 5), (law_K0070038, .sub 3 0 1 35 5)] = true := by decide +kernel

/-- 航空器飛航作業管理規則 第 37-1 條：前項，但前面沒有 -/
theorem f_13cfb5e6b0 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 現職醫事人員改任換敘辦法 第 2 條：《醫事人員人事條例施行細則》沒有第 12 條 -/
theorem f_061171c4f4 : proved .noArticle [(law_L0020034, .art 12 0 false)] = true := by decide +kernel

/-- 農業發展條例施行細則 第 8 條：《農業發展條例》第 12 條第 3 項沒有分款，沒有第 1 款 -/
theorem f_15b34c2a34 : proved .noItem [(law_M0020001, .item 12 0 3 1)] = true := by decide +kernel

/-- 動物用藥品檢驗標準 第 140 條：前項，但前面沒有 -/
theorem f_3eeadbb645 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 高壓氣體勞工安全規則 第 97 條：《高壓氣體勞工安全規則》第 73 條已刪除 -/
theorem f_ba41d2708e : proved .deletedArticle [(law_N0060030, .art 73 0 false), (law_N0060001, .art 73 0 false)] = true := by decide +kernel

/-- 特殊性工業區緩衝地帶及空氣品質監測設施設置標準 第 13 條：《空氣污染防制法施行細則》第 12 條只有 1 項，沒有第 4 項 -/
theorem f_15dc7e5461 : proved .noParagraph [(law_O0020002, .para 12 0 4)] = true := by decide +kernel

/-- 大陸同胞來臺定居者年齡得由七十五歲降低為七十歲審查標準 第 3 條：《國家安全法施行細則》第 12 條已刪除 -/
theorem f_b8ebebaa0b : proved .deletedArticle [(law_A0030029, .art 12 0 false)] = true := by decide +kernel

/-- 香港澳門居民進入臺灣地區及居留定居許可辦法 第 22 條：《香港澳門居民進入臺灣地區及居留定居許可辦法》第 22 條第 2 項第 1 款沒有分目，沒有第 2 目 -/
theorem f_d7362b3052 : proved .noSubitem [(law_Q0020008, .sub 22 0 2 1 2)] = true := by decide +kernel

/-- 臺灣地區與大陸地區貿易許可辦法 第 9 條：《臺灣地區與大陸地區貿易許可辦法》第 9 條第 1 項只有 2 款，沒有第 7 款 -/
theorem f_63dab6c484 : proved .noItem [(law_Q0040002, .item 9 0 1 7), (law_Q0010001, .item 7 0 1 7), (law_Q0010001, .item 7 0 1 7), (law_Q0040002, .item 9 0 1 7), (law_Q0040002, .item 9 0 2 7), (law_Q0040002, .item 9 0 3 7)] = true := by decide +kernel

/-- 專門職業及技術人員高等考試不動產估價師考試規則 第 6 條：目的編號是 2、3、4、5、6、7 -/
theorem f_3f9834536a : proved .itemNumbering [(law_R0040060, .subLabels 6 0 1 2)] = true := by decide +kernel

/-- 交通事業人員員級晉升高員級資位訓練辦法 第 19 條：《交通事業人員員級晉升高員級資位訓練辦法》第 19 條第 2 項只有 3 款，沒有第 6 款 -/
theorem f_165c1969f1 : proved .noItem [(law_S0020040, .item 19 0 2 6), (law_S0020009, .item 13 0 1 6), (law_S0020040, .item 19 0 1 6), (law_S0020040, .item 19 0 2 6), (law_S0020040, .item 19 0 3 6)] = true := by decide +kernel

/-- 警佐警察人員晉升警正官等訓練辦法 第 19 條：《警佐警察人員晉升警正官等訓練辦法》第 19 條第 2 項只有 3 款，沒有第 5 款 -/
theorem f_2619e2e7a4 : proved .noItem [(law_S0020041, .item 19 0 2 5), (law_S0020005, .item 13 0 1 5), (law_S0020041, .item 19 0 1 5), (law_S0020041, .item 19 0 2 5), (law_S0020041, .item 19 0 3 5)] = true := by decide +kernel

/-- 公務人員俸給法施行細則 第 16 條：前2項，但前面沒有 -/
theorem f_837d17efb7 : proved .noPrevious [({}, .prev 2 1)] = true := by decide +kernel

/-- 中華電信股份有限公司從業人員退休撫卹及資遣辦法 第 1 條：《中華電信股份有限公司條例》已廢止 -/
theorem f_d996ab23dd : proved .repealedLaw [(law_K0000053, .art 11 0 false)] = true := by decide +kernel

/-- 軍事學校聘任教職員退休辦法 第 1 條：《學校教職員退休條例施行細則》已廢止 -/
theorem f_c281ca7f73 : proved .repealedLaw [(law_H0150005, .art 14 0 false)] = true := by decide +kernel

/-- 金門馬祖東沙南沙地區無法發還土地地價補償辦法 第 2 條：《金門馬祖東沙南沙地區安全及輔導條例》已廢止 -/
theorem f_200c9a771b : proved .repealedLaw [(law_F0070011, .para 14 1 1), (law_A0030121, .para 14 1 1), (law_A0030132, .para 14 1 1)] = true := by decide +kernel

/-- 證券投資人及期貨交易人保護機構調處委員會組織及調處辦法 第 8 條：《律師法》第 44 條沒有分款，沒有第 4 款 -/
theorem f_82f9883c34 : proved .noItem [(law_I0020006, .item 44 0 1 4)] = true := by decide +kernel

/-- 輻射防護服務相關業務管理辦法 第 8 條：《輻射防護服務相關業務管理辦法》第 8 條只有 3 款，沒有第 6 款 -/
theorem f_55b58f015e : proved .noItem [(law_J0160020, .item 8 0 1 6), (law_J0160009, .item 3 0 1 6), (law_J0160020, .item 8 0 1 6)] = true := by decide +kernel

/-- 公私場所固定污染源空氣污染物排放量申報管理辦法 第 9 條：《空氣污染防制法》第 3 條只有 1 項，沒有第 3 項 -/
theorem f_c0ed307ae4 : proved .noParagraph [(law_O0020001, .item 3 0 3 1), (law_O0020066, .item 3 0 3 1)] = true := by decide +kernel

/-- 國民大會同意權行使辦法 第 1 條：《中華民國憲法增修條文》第 1 條只有 2 項，沒有第 8 項 -/
theorem f_49014199c2 : proved .noParagraph [(law_A0000002, .para 1 0 8)] = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 6 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem f_84c3f04380 : proved .repealedLaw [(law_S0080004, .art 8 0 false)] = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 38 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem f_bef518bd3f : proved .repealedLaw [(law_S0080004, .art 14 0 false)] = true := by decide +kernel

/-- 兒童及少年福利與權益保障法施行細則 第 2 條：《兒童及少年福利與權益保障法》第 47 條第 2 項沒有分款，沒有第 7 款 -/
theorem f_54e61d3d84 : proved .noItem [(law_D0050001, .item 47 0 2 7)] = true := by decide +kernel

/-- 發展觀光條例裁罰標準 第 15 條：《發展觀光條例》第 8 條只有 2 項，沒有第 5 項 -/
theorem f_39d78c139b : proved .noParagraph [(law_K0110001, .para 8 0 5), (law_K0110026, .para 8 0 5)] = true := by decide +kernel

/-- 營利事業投資電影片製作業製作國產電影片投資抵減辦法 第 3 條：《電影法》沒有第 39-1 條 -/
theorem f_04a7929c62 : proved .noArticle [(law_P0040002, .para 39 1 1)] = true := by decide +kernel

/-- 計程車運輸合作社設置管理辦法 第 18 條：《合作社法》第 13 條已刪除 -/
theorem f_6988bbc13d : proved .deletedArticle [(law_D0050112, .art 13 0 false)] = true := by decide +kernel

/-- 冷凍空調業管理條例施行細則 第 7 條：《冷凍空調業管理條例》第 9 條只有 1 項，沒有第 2 項 -/
theorem f_4f81db0c87 : proved .noParagraph [(law_J0030079, .para 9 0 2)] = true := by decide +kernel

/-- 食品與相關產品查驗登記業務委託辦法 第 20 條：《食品安全衛生管理法》第 11 條只有 2 項，沒有第 3 項 -/
theorem f_744e62c9d4 : proved .noParagraph [(law_L0040001, .para 11 0 3), (law_L0040061, .para 11 0 3)] = true := by decide +kernel

/-- 專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則 第 6 條：《專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則》第 6 條第 1 項沒有分款，沒有第 1 款 -/
theorem f_d46c1833b0 : proved .noItem [(law_R0040065, .item 6 0 1 1), (law_R0040065, .item 6 0 1 1), (law_R0040065, .item 6 0 2 1), (law_R0040065, .item 6 0 3 1)] = true := by decide +kernel

/-- 專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則 第 6 條：《專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則》第 6 條第 1 項沒有分款，沒有第 2 款 -/
theorem f_fd4149bdcc : proved .noItem [(law_R0040065, .item 6 0 1 2), (law_R0040065, .item 6 0 1 2), (law_R0040065, .item 6 0 2 2), (law_R0040065, .item 6 0 3 2)] = true := by decide +kernel

/-- 所得基本稅額條例施行細則 第 5 條：《所得基本稅額條例施行細則》第 5 條第 8 項只有 3 款，沒有第 9 款 -/
theorem f_63175b2ec0 : proved .noItem [(law_G0340116, .item 5 0 8 9), (law_G0340116, .item 5 0 1 9), (law_G0340116, .item 5 0 2 9), (law_G0340116, .item 5 0 3 9), (law_G0340116, .item 5 0 4 9), (law_G0340116, .item 5 0 5 9), (law_G0340116, .item 5 0 6 9), (law_G0340116, .item 5 0 7 9), (law_G0340116, .item 5 0 8 9), (law_G0340116, .item 5 0 9 9), (law_G0340116, .item 5 0 10 9), (law_G0340116, .item 5 0 11 9), (law_G0340116, .item 5 0 12 9)] = true := by decide +kernel

/-- 鐵路列車駕駛人員檢定給證管理規則 第 16 條：《鐵路法》第 6 條只有 1 項，沒有第 3 項 -/
theorem f_416819ec23 : proved .noParagraph [(law_K0030001, .para 6 0 3), (law_K0030020, .para 6 0 3)] = true := by decide +kernel

/-- 老人福利服務專業人員資格及訓練辦法 第 13 條：《專門職業及技術人員高等考試社會工作師考試規則》第 5 條只有 3 項，沒有第 4 項 -/
theorem f_fe3d0bd11a : proved .noParagraph [(law_R0040058, .para 5 0 4)] = true := by decide +kernel

/-- 警正警察人員晉升警監官等訓練辦法 第 19 條：《警正警察人員晉升警監官等訓練辦法》第 19 條第 2 項只有 3 款，沒有第 4 款 -/
theorem f_ae32183e2b : proved .noItem [(law_S0020056, .item 19 0 2 4), (law_S0020005, .item 13 0 1 4), (law_S0020056, .item 19 0 1 4), (law_S0020056, .item 19 0 2 4), (law_S0020056, .item 19 0 3 4)] = true := by decide +kernel

/-- 警正警察人員晉升警監官等訓練辦法 第 19 條：《警正警察人員晉升警監官等訓練辦法》第 19 條第 2 項只有 3 款，沒有第 8 款 -/
theorem f_592cfc1753 : proved .noItem [(law_S0020056, .item 19 0 2 8), (law_S0020005, .item 13 0 1 8), (law_S0020056, .item 19 0 1 8), (law_S0020056, .item 19 0 2 8), (law_S0020056, .item 19 0 3 8)] = true := by decide +kernel

/-- 菸害防制及衛生保健基金收支保管及運用辦法 第 1 條：《菸害防制法》第 34 條只有 1 項，沒有第 2 項 -/
theorem f_1d90adf9e0 : proved .noParagraph [(law_L0070021, .para 34 0 2)] = true := by decide +kernel

/-- 專營電子支付機構收受儲值款項準備金繳存及查核辦法 第 9 條：《電子支付機構管理條例》第 14 條只有 1 項，沒有第 2 項 -/
theorem f_fc7503aa5b : proved .noParagraph [(law_G0380237, .para 14 0 2), (law_G0430009, .para 14 0 2)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 1 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_510f765e30 : proved .repealedLaw [(law_A0030237, .art 20 0 false)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_f33b037755 : proved .repealedLaw [(law_A0030237, .art 20 0 false)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_fe8c8631b6 : proved .repealedLaw [(law_A0030237, .para 20 0 4)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_e41323d706 : proved .repealedLaw [(law_A0030237, .para 20 0 4)] = true := by decide +kernel

/-- 金融機構承受災區放款擔保品全部毀損或滅失補助辦法 第 1 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_ac928e52cb : proved .repealedLaw [(law_A0030237, .art 18 0 false)] = true := by decide +kernel

/-- 金融機構承受災區放款擔保品全部毀損或滅失補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_76cf741541 : proved .repealedLaw [(law_A0030237, .art 18 0 false)] = true := by decide +kernel

/-- 運動彩券管理辦法 第 12 條：《運動彩券管理辦法》第 11 條只有 1 項，沒有第 2 項 -/
theorem f_37434cc6dd : proved .noParagraph [(law_H0120053, .para 11 0 2), (law_H0120053, .para 11 0 2)] = true := by decide +kernel

/-- 再生能源熱利用獎勵補助辦法 第 5 條：前4項，但前面沒有 -/
theorem f_83928c568f : proved .noPrevious [({}, .prev 4 4)] = true := by decide +kernel

/-- 興辦工業人使用毗連非都市土地擴展計畫申請審查辦法 第 5 條：《水利法施行細則》第 46 條已刪除 -/
theorem f_520b28b77c : proved .deletedArticle [(law_J0110002, .art 46 0 false)] = true := by decide +kernel

/-- 興辦工業人使用毗連非都市土地擴展計畫申請審查辦法 第 10 條：《水利法施行細則》第 46 條已刪除 -/
theorem f_f667034c82 : proved .deletedArticle [(law_J0110002, .art 46 0 false)] = true := by decide +kernel

/-- 目的事業主管機關檢測土壤及地下水備查作業辦法 第 5 條：前項，但前面沒有 -/
theorem f_7d95bd9547 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 行政院功能業務與組織調整暫行條例施行期間各機關依組織法規聘任人員權益保障處理辦法 第 4 條：《公務人員退休法》已廢止 -/
theorem f_f2d1c4f9d9 : proved .repealedLaw [(law_S0080001, .para 4 0 1)] = true := by decide +kernel

/-- 行政院功能業務與組織調整暫行條例施行期間各機關依組織法規聘任人員權益保障處理辦法 第 4 條：《學校教職員退休條例》已廢止 -/
theorem f_7c004ec2da : proved .repealedLaw [(law_H0150004, .item 3 0 1 2)] = true := by decide +kernel

/-- 未產生經濟效益之非都市土地之水利用地認定標準 第 2 條：《區域計畫法施行細則》第 15 條第 1 項只有 6 款，沒有第 12 款 -/
theorem f_4ae7d359f3 : proved .noItem [(law_D0070031, .item 15 0 1 12)] = true := by decide +kernel

/-- 家事事件審理細則 第 157 條：《精神衛生法》第 42 條只有 2 項，沒有第 4 項 -/
theorem f_84942337c1 : proved .noParagraph [(law_L0020030, .para 42 0 4)] = true := by decide +kernel

/-- 離岸風力發電示範獎勵辦法 第 15 條：《再生能源發展條例》第 14 條第 2 項沒有分款，沒有第 2 款 -/
theorem f_1a4cf8d1fb : proved .noItem [(law_J0130032, .item 14 0 2 2), (law_J0130063, .item 14 0 2 2)] = true := by decide +kernel

/-- 消防機具器材及設備登錄機構規費收費標準 第 2 條：《消防機具器材及設備登錄機構規費收費標準》沒有第 8 條 -/
theorem f_4eff150558 : proved .noArticle [(law_D0120052, .art 8 0 false)] = true := by decide +kernel

/-- 高級中等以下學校體育班設立辦法 第 11 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_fa15d8a994 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 專科以上學校兼任教師聘任辦法 第 8 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_b38b384919 : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 專科以上學校兼任教師聘任辦法 第 8 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_868ff644ab : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 專科以上學校兼任教師聘任辦法 第 8 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_ae21d64d16 : proved .noArticle [(law_H0080067, .para 27 1 4)] = true := by decide +kernel

/-- 中小企業研究發展支出適用投資抵減辦法 第 8 條：《中小企業研究發展支出適用投資抵減辦法》第 8 條只有 1 項，沒有第 3 項 -/
theorem f_e155b2c2de : proved .noParagraph [(law_J0140015, .para 8 0 3), (law_J0140001, .para 9 0 3)] = true := by decide +kernel

/-- 緩起訴處分金與認罪協商金補助款收支運用及監督管理辦法 第 4 條：《刑事訴訟法》第 4 條只有 1 項，沒有第 2 項 -/
theorem f_866d2f0aad : proved .noParagraph [(law_C0010001, .item 4 0 2 4), (law_I0030046, .item 4 0 2 4)] = true := by decide +kernel

/-- 緩起訴處分金與認罪協商金補助款收支運用及監督管理辦法 第 5 條：《刑事訴訟法》第 29 條只有 1 項，沒有第 3 項 -/
theorem f_a1722e9266 : proved .noParagraph [(law_C0010001, .item 29 0 3 3), (law_I0030046, .item 29 0 3 3)] = true := by decide +kernel

/-- 藥品回收處理辦法 第 5 條：《藥品回收處理辦法》第 5 條第 2 項只有 4 款，沒有第 6 款 -/
theorem f_82f82db0a3 : proved .noItem [(law_L0030079, .item 5 0 2 6), (law_L0030079, .item 5 0 1 6), (law_L0030079, .item 5 0 2 6)] = true := by decide +kernel

/-- 專科以上學校遴聘業界專家協同教學實施辦法 第 6 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_4a0133c81a : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 專科以上學校遴聘業界專家協同教學實施辦法 第 6 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_89b1b78489 : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 專科以上學校遴聘業界專家協同教學實施辦法 第 6 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_8fd1113265 : proved .noArticle [(law_H0080067, .para 27 1 4)] = true := by decide +kernel

/-- 現役軍人營區在職專班招生辦法 第 1 條：《推動募兵制暫行條例》已廢止 -/
theorem f_613e775f3a : proved .repealedLaw [(law_F0040030, .para 7 0 2)] = true := by decide +kernel

/-- 高級中等學校遴聘業界專家協同教學實施辦法 第 7 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_eb3653c6ee : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 高級中等學校遴聘業界專家協同教學實施辦法 第 7 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_0efb893fe8 : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 高級中等學校遴聘業界專家協同教學實施辦法 第 7 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_7f6f3f70cc_2 : proved .noArticle [(law_H0080067, .para 27 1 4)] = true := by decide +kernel

/-- 購買新小型汽機車及中古汽機車報廢或出口換購新車減徵退還新車貨物稅辦法 第 3 條：《購買新小型汽機車及中古汽機車報廢或出口換購新車減徵退還新車貨物稅辦法》第 3 條只有 1 項，沒有第 4 項 -/
theorem f_3ad2477c4f : proved .noParagraph [(law_G0340140, .para 3 0 4)] = true := by decide +kernel

/-- 有線廣播電視系統經營者營運計畫變更申請許可或報請備查辦法 第 2 條：《有線廣播電視系統經營者營運計畫變更申請許可或報請備查辦法》第 2 條第 1 項只有 7 款，沒有第 11 款 -/
theorem f_7a9cd62f20 : proved .noItem [(law_P0050051, .item 2 0 1 11), (law_P0050051, .item 2 0 1 11), (law_P0050051, .item 2 0 2 11)] = true := by decide +kernel

/-- 漁船從事魷釣漁撈作業管理辦法 第 39-1 條：《漁船從事魷釣漁撈作業管理辦法》第 39-1 條第 2 項第 3 款沒有分目，沒有第 1 目 -/
theorem f_16e102553f : proved .noSubitem [(law_M0050063, .sub 39 1 2 3 1), (law_M0050051, .sub 41 0 2 3 1), (law_M0050051, .sub 31 0 2 3 1)] = true := by decide +kernel

/-- 學校辦理藝術家及專業藝術團體駐校實施辦法 第 11 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_1958b366ad : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 學校辦理藝術家及專業藝術團體駐校實施辦法 第 11 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_568d7f5a81 : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 學校辦理藝術家及專業藝術團體駐校實施辦法 第 11 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_9ec83d7f1a_2 : proved .noArticle [(law_H0080067, .para 27 1 4)] = true := by decide +kernel

/-- 農業金融機構防制洗錢辦法 第 1 條：《洗錢防制法》第 9 條只有 2 項，沒有第 3 項 -/
theorem f_747ab6c934 : proved .noParagraph [(law_G0380131, .para 9 0 3)] = true := by decide +kernel

/-- 短期補習班不適任人員認定通報資訊蒐集及查詢處理利用辦法 第 9 條：《性別平等教育法》第 2 條第 1 項沒有分款，沒有第 7 款 -/
theorem f_29c0b4e7ae : proved .noItem [(law_H0080067, .item 2 0 1 7)] = true := by decide +kernel

/-- 就業金卡與就業 PASS 卡及創業家簽證規費收費標準 第 4 條：《就業金卡與就業 PASS 卡及創業家簽證規費收費標準》第 4 條第 3 項只有 2 款，沒有第 3 款 -/
theorem f_fad69de980 : proved .noItem [(law_D0080205, .sub 4 0 3 3 2)] = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 52 條：《學校教職員退休條例施行細則》已廢止 -/
theorem f_5974221310 : proved .repealedLaw [(law_H0150005, .art 20 0 false)] = true := by decide +kernel

/-- 特定體育團體建立運動教練資格檢定及管理辦法 第 4 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_4f89ef7846 : proved .noArticle [(law_H0080067, .item 27 1 1 1)] = true := by decide +kernel

/-- 特定體育團體建立運動教練資格檢定及管理辦法 第 4-1 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_a22584eb2e : proved .noArticle [(law_H0080067, .item 27 1 1 2)] = true := by decide +kernel

/-- 特定體育團體建立運動教練資格檢定及管理辦法 第 13 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_49fcfad109 : proved .noArticle [(law_H0080067, .item 27 1 1 2)] = true := by decide +kernel

/-- 偏遠地區學校專案聘任教師甄選聘任辦法 第 14-3 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_a71153d81f : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 偏遠地區學校專案聘任教師甄選聘任辦法 第 14-3 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_f150bc9ce1 : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 偏遠地區學校專案聘任教師甄選聘任辦法 第 14-3 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_c85044fd22 : proved .noArticle [(law_H0080067, .para 27 1 4)] = true := by decide +kernel

/-- 國家科學及技術委員會所管特定非公務機關資通安全管理作業辦法 第 1 條：《資通安全管理法》第 16 條只有 3 項，沒有第 6 項 -/
theorem f_5c11ce08be : proved .noParagraph [(law_A0030297, .para 16 0 6)] = true := by decide +kernel

/-- 國防部所管特定非公務機關資通安全管理作業辦法 第 1 條：《資通安全管理法》第 16 條只有 3 項，沒有第 6 項 -/
theorem f_b53205d90e : proved .noParagraph [(law_A0030297, .para 16 0 6)] = true := by decide +kernel

/-- 自願性休漁獎勵辦法 第 8 條：《漁業動力用油優惠油價標準》第 13 條第 1 項只有 2 款，沒有第 5 款 -/
theorem f_c239442975 : proved .noItem [(law_J0120035, .item 13 0 1 5)] = true := by decide +kernel

/-- 無人載具科技創新實驗計畫牌照核發辦法 第 3 條：《無人載具科技創新實驗條例》第 5 條第 1 項沒有分款，沒有第 19 款 -/
theorem f_84c7109a64 : proved .noItem [(law_J0030147, .item 5 0 1 19)] = true := by decide +kernel

/-- 兒童課後照顧服務班與中心不適任人員認定通報資訊蒐集及查詢處理利用辦法 第 11 條：《性別平等教育法》第 2 條第 1 項沒有分款，沒有第 7 款 -/
theorem f_db90f8ac49 : proved .noItem [(law_H0080067, .item 2 0 1 7)] = true := by decide +kernel

/-- 文化部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_07478e00bc : proved .repealedLaw [(law_L0050039, .para 9 0 3)] = true := by decide +kernel

/-- 原住民族委員會對受嚴重特殊傳染性肺炎影響原住民族產業事業振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_4afa5ea48e : proved .repealedLaw [(law_L0050039, .para 9 0 3)] = true := by decide +kernel

/-- 交通部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_9c053eed7e : proved .repealedLaw [(law_L0050039, .para 9 0 3)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 8 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_1bf250787f : proved .repealedLaw [(law_L0050039, .para 9 0 1)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 25-1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_03e7e89759 : proved .repealedLaw [(law_L0050039, .para 9 0 1)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 26 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_427e451211 : proved .repealedLaw [(law_L0050039, .para 9 0 1)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 29-1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_fffa18cb3a : proved .repealedLaw [(law_L0050039, .para 9 0 1)] = true := by decide +kernel

/-- 勞動部對受嚴重特殊傳染性肺炎影響勞工紓困辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_1317564b2d : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 液化石油氣容器檢驗機構登錄及管理辦法 第 22 條：《公共危險物品及可燃性高壓氣體製造儲存處理場所設置標準暨安全管理辦法》第 75 條已刪除 -/
theorem f_1eb00a1e15 : proved .deletedArticle [(law_D0120025, .art 75 0 false)] = true := by decide +kernel

/-- 因應嚴重特殊傳染性肺炎振興三倍券發放辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_eb35b6730b : proved .repealedLaw [(law_L0050039, .para 9 0 3)] = true := by decide +kernel

/-- 國家通訊傳播委員會對廣播電視事業協助播送嚴重特殊傳染性肺炎防疫訊息所受影響補貼辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_eb275239b0 : proved .repealedLaw [(law_L0050039, .para 9 0 3)] = true := by decide +kernel

/-- 因應嚴重特殊傳染性肺炎振興五倍券發放辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_727c7dc5c5 : proved .repealedLaw [(law_L0050039, .para 9 0 3)] = true := by decide +kernel

/-- 外國專業人才及其配偶子女申請永久居留無不良素行認定標準 第 2 條：《外國專業人才延攬及僱用法》第 16 條第 1 項沒有分款，沒有第 1 款 -/
theorem f_f4028fb15c : proved .noItem [(law_A0030295, .item 16 0 1 1)] = true := by decide +kernel

/-- 數位發展部協助產業創新活動補助獎勵及輔導辦法 第 5 條：《數位發展部協助產業創新活動補助獎勵及輔導辦法》第 5 條只有 3 款，沒有第 7 款 -/
theorem f_e8ca3d2d46 : proved .noItem [(law_J0030155, .item 5 0 1 7), (law_J0040051, .item 3 0 1 7), (law_J0030155, .item 5 0 1 7)] = true := by decide +kernel

/-- 數位發展部協助產業創新活動補助獎勵及輔導辦法 第 5 條：《數位發展部協助產業創新活動補助獎勵及輔導辦法》第 5 條只有 3 款，沒有第 13 款 -/
theorem f_07cc7bcb21 : proved .noItem [(law_J0030155, .item 5 0 1 13), (law_J0040051, .item 3 0 1 13), (law_J0030155, .item 5 0 1 13)] = true := by decide +kernel

/-- 全民共享經濟成果普發現金辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_da4c439a18 : proved .repealedLaw [(law_A0030343, .para 4 0 1)] = true := by decide +kernel

/-- 經濟部推動產業及中小企業升級轉型辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_aae81e6e95 : proved .repealedLaw [(law_A0030343, .art 4 0 false)] = true := by decide +kernel

/-- 衛生福利部因應疫後補助國民年金保險費辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_1d05eb0536 : proved .repealedLaw [(law_A0030343, .art 4 0 false)] = true := by decide +kernel

/-- 教育部疫後就學貸款補助辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_2073fdc7bc : proved .repealedLaw [(law_A0030343, .art 4 0 false)] = true := by decide +kernel

/-- 交通部促進公共運輸使用補助辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_de22e4b0f7 : proved .repealedLaw [(law_A0030343, .art 4 0 false)] = true := by decide +kernel

/-- 內政部對中產以下自用住宅貸款戶支持辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_69a6d004cb : proved .repealedLaw [(law_A0030343, .art 3 0 false)] = true := by decide +kernel

/-- 長期照顧特約管理辦法 第 25 條：《長期照顧服務人員訓練認證繼續教育及登錄辦法》沒有第 19-1 條 -/
theorem f_f5b069da37 : proved .noArticle [(law_L0070045, .art 19 1 false)] = true := by decide +kernel

/-- 洗錢防制法第十七條第四項申報通報資料管理運用辦法 第 2 條：《洗錢防制法第十七條第四項申報通報資料管理運用辦法》第 2 條只有 1 項，沒有第 29 項 -/
theorem f_4827296ea2 : proved .noParagraph [(law_I0030064, .para 2 0 29)] = true := by decide +kernel

/-- 再生醫療製劑查驗登記及許可審查準則 第 2 條：《再生醫療製劑查驗登記及許可審查準則》第 2 條只有 1 項，沒有第 3 項 -/
theorem f_d9127f03d0 : proved .noParagraph [(law_L0030147, .para 2 0 3)] = true := by decide +kernel

/-- 外送員交通安全管理規則 第 5 條：《道路交通安全講習委託辦理辦法》第 5 條只有 1 項，沒有第 2 項 -/
theorem f_85ae29a5de : proved .noParagraph [(law_K0040077, .item 5 0 2 4)] = true := by decide +kernel

/-- 災害防救法 第 2 條：「災害防救基本計畫」的定義用到「災害防救計畫」，「災害防救計畫」的定義又用到「災害防救基本計畫」 -/
theorem c_34c0cbada2 : circular (law_D0120014.defs [(2, 0)]) zh!"災害防救基本計畫" zh!"災害防救計畫" = true := by decide +kernel

/-- 電業法 第 2 條：「輸配電業」的定義用到「電力網」，「電力網」的定義又用到「輸配電業」 -/
theorem c_cdc9a83097 : circular (law_J0030011.defs [(2, 0)]) zh!"輸配電業" zh!"電力網" = true := by decide +kernel

/-- 公路法 第 2 條：「慢車」的定義用到「車輛」，「車輛」的定義又用到「慢車」 -/
theorem c_4f09fd6e58 : circular (law_K0040001.defs [(2, 0)]) zh!"慢車" zh!"車輛" = true := by decide +kernel

/-- 船舶法 第 3 條：「特種用途船」的定義用到「船舶」，「船舶」的定義又用到「特種用途船」 -/
theorem c_829898826f : circular (law_K0070004.defs [(3, 0)]) zh!"特種用途船" zh!"船舶" = true := by decide +kernel

/-- 農藥管理法 第 5 條：「加工」的定義用到「農藥原體」，「農藥原體」的定義又用到「加工」 -/
theorem c_fab3562028 : circular (law_M0140012.defs [(5, 0)]) zh!"加工" zh!"農藥原體" = true := by decide +kernel

/-- 勞動基準法 第 2 條：「勞工」的定義用到「工資」，「工資」的定義又用到「勞工」 -/
theorem c_f5635d1292 : circular (law_N0030001.defs [(2, 0)]) zh!"勞工" zh!"工資" = true := by decide +kernel

/-- 資源循環推動法 第 3 條：「再生資源」的定義用到「循環利用」，「循環利用」的定義又用到「再生資源」 -/
theorem c_f49d65732d : circular (law_O0050049.defs [(3, 0)]) zh!"再生資源" zh!"循環利用" = true := by decide +kernel

/-- 環境用藥管理法 第 5 條：「特殊環境用藥」的定義用到「環境用藥原體」，「環境用藥原體」的定義又用到「特殊環境用藥」 -/
theorem c_51d04583fa : circular (law_O0060001.defs [(5, 0)]) zh!"特殊環境用藥" zh!"環境用藥原體" = true := by decide +kernel

/-- 金融資產證券化條例 第 4 條：「特殊目的公司」的定義用到「證券化」，「證券化」的定義又用到「特殊目的公司」 -/
theorem c_4d3759e9f6 : circular (law_G0380122.defs [(4, 0)]) zh!"特殊目的公司" zh!"證券化" = true := by decide +kernel

/-- 不動產證券化條例 第 4 條：「不動產資產信託」的定義用到「受益證券」，「受益證券」的定義又用到「不動產資產信託」 -/
theorem c_b904dd0f3b : circular (law_G0380169.defs [(4, 0)]) zh!"不動產資產信託" zh!"受益證券" = true := by decide +kernel

/-- 核子事故緊急應變法 第 2 條：「區域民眾防護應變計畫」的定義用到「緊急應變計畫」，「緊急應變計畫」的定義又用到「區域民眾防護應變計畫」 -/
theorem c_98b3a49f33 : circular (law_J0160056.defs [(2, 0)]) zh!"區域民眾防護應變計畫" zh!"緊急應變計畫" = true := by decide +kernel

/-- 祭祀公業條例 第 3 條：「享祀人」的定義用到「祭祀公業」，「祭祀公業」的定義又用到「享祀人」 -/
theorem c_a7bfff87f4 : circular (law_D0020063.defs [(3, 0)]) zh!"享祀人" zh!"祭祀公業" = true := by decide +kernel

/-- 高級中等學校建教合作實施及建教生權益保障法 第 3 條：「建教合作」的定義用到「建教生」，「建教生」的定義又用到「建教合作」 -/
theorem c_ba4a812915 : circular (law_H0060042.defs [(3, 0)]) zh!"建教合作" zh!"建教生" = true := by decide +kernel

/-- 教師待遇條例 第 4 條：「年功薪」的定義用到「薪級」，「薪級」的定義又用到「年功薪」 -/
theorem c_ae1613f738 : circular (law_H0150046.defs [(4, 0)]) zh!"年功薪" zh!"薪級" = true := by decide +kernel

/-- 國民法官法 第 2 條：「國民法官」的定義用到「終局評議」，「終局評議」的定義又用到「國民法官」 -/
theorem c_5e71f88d9f : circular (law_A0030320.defs [(2, 0)]) zh!"國民法官" zh!"終局評議" = true := by decide +kernel

/-- 外送員權益保障及外送平臺管理法 第 3 條：「外送員」的定義用到「外送服務契約」，「外送服務契約」的定義又用到「外送員」 -/
theorem c_0e65a4ad89 : circular (law_N0020024.defs [(3, 0)]) zh!"外送員" zh!"外送服務契約" = true := by decide +kernel

/-- 外送員權益保障及外送平臺管理法 第 3 條：「合作商家」的定義用到「外送合作契約」，「外送合作契約」的定義又用到「合作商家」 -/
theorem c_91c578cc6d : circular (law_N0020024.defs [(3, 0)]) zh!"合作商家" zh!"外送合作契約" = true := by decide +kernel

/-- 在中華民國專屬經濟海域或大陸礁層建造使用改變拆除人工島嶼設施或結構許可辦法 第 3 條：「建造」的定義用到「結構」，「結構」的定義又用到「建造」 -/
theorem c_7f07c522f9 : circular (law_A0030122.defs [(3, 0)]) zh!"建造" zh!"結構" = true := by decide +kernel

/-- 關務人員職期調任互調或輪調辦法 第 2 條：「調任」的定義用到「調動」，「調動」的定義又用到「調任」 -/
theorem c_b885320b20 : circular (law_G0350040.defs [(2, 0)]) zh!"調任" zh!"調動" = true := by decide +kernel

/-- 信用卡業務機構管理辦法 第 2 條：「信用卡」的定義用到「發卡機構」，「發卡機構」的定義又用到「信用卡」 -/
theorem c_d48ac77600 : circular (law_G0380055.defs [(2, 0)]) zh!"信用卡" zh!"發卡機構" = true := by decide +kernel

/-- 受刑人及被告補償金發給辦法 第 2 條：「受傷」的定義用到「失能」，「失能」的定義又用到「受傷」 -/
theorem c_19b561ea30 : circular (law_I0040047.defs [(2, 0)]) zh!"受傷" zh!"失能" = true := by decide +kernel

/-- 輸配電設備裝置規則 第 7 條：「路肩」的定義用到「車道」，「車道」的定義又用到「路肩」 -/
theorem c_413e95be87 : circular (law_J0030019.defs [(7, 0)]) zh!"路肩" zh!"車道" = true := by decide +kernel

/-- 有線廣播電視系統工程技術管理辦法 第 2 條：「分配點」的定義用到「次分配線」，「次分配線」的定義又用到「分配點」 -/
theorem c_468ed1db9a : circular (law_K0060028.defs [(2, 0)]) zh!"分配點" zh!"次分配線" = true := by decide +kernel

/-- 固定通信業務管理規則 第 2 條：「固定通信業務」的定義用到「經營者」，「經營者」的定義又用到「固定通信業務」 -/
theorem c_743149b889 : circular (law_K0060050.defs [(2, 0)]) zh!"固定通信業務" zh!"經營者" = true := by decide +kernel

/-- 液化氣體船構造與設備規則 第 3 條：「公用空間」的定義用到「起居艙空間」，「起居艙空間」的定義又用到「公用空間」 -/
theorem c_d5fe3068ce : circular (law_K0070038.defs [(3, 0)]) zh!"公用空間" zh!"起居艙空間" = true := by decide +kernel

/-- 液化氣體船構造與設備規則 第 3 條：「空艙空間」的定義用到「貨物區域」，「貨物區域」的定義又用到「空艙空間」 -/
theorem c_ca4bca3d32 : circular (law_K0070038.defs [(3, 0)]) zh!"空艙空間" zh!"貨物區域" = true := by decide +kernel

/-- 大眾捷運系統土地開發辦法 第 3 條：「土地開發」的定義用到「開發用地」，「開發用地」的定義又用到「土地開發」 -/
theorem c_d2fda47ae1 : circular (law_K0120005.defs [(3, 0)]) zh!"土地開發" zh!"開發用地" = true := by decide +kernel

/-- 漁船船員管理規則 第 2 條：「幹部船員」的定義用到「電信員」，「電信員」的定義又用到「幹部船員」 -/
theorem c_499eba7445 : circular (law_M0050006.defs [(2, 0)]) zh!"幹部船員" zh!"電信員" = true := by decide +kernel

/-- 一般廢棄物回收清除處理辦法 第 2 條：「分類」的定義用到「回收」，「回收」的定義又用到「分類」 -/
theorem c_b6ee47e79c : circular (law_O0050024.defs [(2, 0)]) zh!"分類" zh!"回收" = true := by decide +kernel

/-- 廢容器回收貯存清除處理方法及設施標準 第 2 條：「回收」的定義用到「廢容器」，「廢容器」的定義又用到「回收」 -/
theorem c_0809745029 : circular (law_O0050054.defs [(2, 0)]) zh!"回收" zh!"廢容器" = true := by decide +kernel

/-- 氟氯烴管理辦法 第 2 條：「回收」的定義用到「氟氯烴」，「氟氯烴」的定義又用到「回收」 -/
theorem c_925cd8c713 : circular (law_O0020052.defs [(2, 0)]) zh!"回收" zh!"氟氯烴" = true := by decide +kernel

/-- 公路通行費徵收管理辦法 第 2 條：「人工收費」的定義用到「收費車道」，「收費車道」的定義又用到「人工收費」 -/
theorem c_e83c7c9729 : circular (law_K0040047.defs [(2, 0)]) zh!"人工收費" zh!"收費車道" = true := by decide +kernel

/-- 蒙特婁議定書列管化學物質管理辦法 第 2 條：「列管化學物質」的定義用到「回收」，「回收」的定義又用到「列管化學物質」 -/
theorem c_2eb5f54b4d : circular (law_O0020074.defs [(2, 0)]) zh!"列管化學物質" zh!"回收" = true := by decide +kernel

/-- 商標電子申請及電子送達實施辦法 第 2 條：「受送達人」的定義用到「電子送達」，「電子送達」的定義又用到「受送達人」 -/
theorem c_965f3e0080 : circular (law_J0070038.defs [(2, 0)]) zh!"受送達人" zh!"電子送達" = true := by decide +kernel

/-- 興辦工業人使用毗連非都市土地擴展計畫申請審查辦法 第 3 條：「原廠」的定義用到「擴展工業」，「擴展工業」的定義又用到「原廠」 -/
theorem c_15679d5e4c : circular (law_J0030099.defs [(3, 0)]) zh!"原廠" zh!"擴展工業" = true := by decide +kernel

/-- 機械類產品型式驗證實施及監督管理辦法 第 2 條：「機械類產品」的定義用到「產製」，「產製」的定義又用到「機械類產品」 -/
theorem c_38edb4db05 : circular (law_N0060062.defs [(2, 0)]) zh!"機械類產品" zh!"產製" = true := by decide +kernel

/-- 溫室氣體認證機構及查驗機構管理辦法 第 2 條：「查證」的定義用到「查驗」，「查驗」的定義又用到「查證」 -/
theorem c_ee59a8ef6a : circular (law_O0020104.defs [(2, 0)]) zh!"查證" zh!"查驗" = true := by decide +kernel

/-- 飼料或飼料添加物輸入查驗辦法 第 2 條：「查驗」的定義用到「臨場查核」，「臨場查核」的定義又用到「查驗」 -/
theorem c_d0c8848d1a : circular (law_M0060091.defs [(2, 0)]) zh!"查驗" zh!"臨場查核" = true := by decide +kernel

/-- 重大鐵道事故調查作業處理規則 第 2 條：「主任調查官」的定義用到「專案調查小組」，「專案調查小組」的定義又用到「主任調查官」 -/
theorem c_5f880aa61a : circular (law_K0030023.defs [(2, 0)]) zh!"主任調查官" zh!"專案調查小組" = true := by decide +kernel

/-- 電信事業用戶查詢通信紀錄及帳務紀錄作業辦法 第 2 條：「用戶」的定義用到「通信紀錄」，「通信紀錄」的定義又用到「用戶」 -/
theorem c_ff07f6e573 : circular (law_K0060125.defs [(2, 0)]) zh!"用戶" zh!"通信紀錄" = true := by decide +kernel

/-- 餐飲業空氣污染防制設施管理辦法 第 2 條：「排氣管線」的定義用到「污染防制設施」，「污染防制設施」的定義又用到「排氣管線」 -/
theorem c_a0abf2145c : circular (law_O0020127.defs [(2, 0)]) zh!"排氣管線" zh!"污染防制設施" = true := by decide +kernel

/-- 地熱能發電示範獎勵辦法 第 3 條：「招商獎勵金」的定義用到「申請人」，「申請人」的定義又用到「招商獎勵金」 -/
theorem c_0bdf540ca2 : circular (law_J0130097.defs [(3, 0)]) zh!"招商獎勵金" zh!"申請人" = true := by decide +kernel

/-- 溫室氣體減量額度交易拍賣及移轉管理辦法 第 2 條：「編碼」的定義用到「註銷」，「註銷」的定義又用到「編碼」 -/
theorem c_85ffe88bc3 : circular (law_O0020138.defs [(2, 0)]) zh!"編碼" zh!"註銷" = true := by decide +kernel

/-- 溫室氣體減量額度交易拍賣及移轉管理辦法 第 2 條：「註銷」的定義用到「額度帳戶」，「額度帳戶」的定義又用到「註銷」 -/
theorem c_7990aeebe3 : circular (law_O0020138.defs [(2, 0)]) zh!"註銷" zh!"額度帳戶" = true := by decide +kernel

/-- 小水力發電示範獎勵辦法 第 3 條：「小水力獎勵金」的定義用到「申請人」，「申請人」的定義又用到「小水力獎勵金」 -/
theorem c_81d5c34df8 : circular (law_J0130100.defs [(3, 0)]) zh!"小水力獎勵金" zh!"申請人" = true := by decide +kernel

/-- 戒嚴時期人民受損權利回復條例 第 6 條：《懲治叛亂條例》已廢止 -/
theorem m_f2c4ffa6c4 : namesRepealed law_C0000010 zh!"懲治叛亂條例" (law_A0000007.nodes (6, 0)) = true := by decide +kernel

/-- 戒嚴時期不當叛亂暨匪諜審判案件補償條例 第 15-1 條：《戡亂時期檢肅匪諜條例》已廢止 -/
theorem m_b973ae0399 : namesRepealed law_C0000012 zh!"戡亂時期檢肅匪諜條例" (law_F0120018.nodes (15, 1)) = true := by decide +kernel

/-- 行政院原住民族委員會文化園區管理局組織條例 第 1 條：《行政院原住民族委員會組織條例》已廢止 -/
theorem m_015383cc82 : namesRepealed law_D0000123 zh!"行政院原住民族委員會組織條例" (law_D0000128.nodes (1, 0)) = true := by decide +kernel

/-- 法院組織法 第 114-1 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_67ebc66cac : namesRepealed law_S0020003 zh!"雇員管理規則" (law_A0010053.nodes (114, 1)) = true := by decide +kernel

/-- 中華民國六十年罪犯減刑條例 第 2 條：《懲治叛亂條例》已廢止 -/
theorem m_6a1620ea57 : namesRepealed law_C0000010 zh!"懲治叛亂條例" (law_C0010006.nodes (2, 0)) = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem m_ed4d9f5a2e : namesRepealed law_C0000005 zh!"懲治盜匪條例" (law_C0010007.nodes (4, 0)) = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem m_ef0e8b8acd : namesRepealed law_C0000005 zh!"懲治盜匪條例" (law_C0010017.nodes (4, 0)) = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem m_c9ce9a2cb4 : namesRepealed law_C0000005 zh!"懲治盜匪條例" (law_C0010018.nodes (4, 0)) = true := by decide +kernel

/-- 消防法 第 7 條：《消防設備師及消防設備士管理辦法》已廢止 -/
theorem m_b755f68eb6 : namesRepealed law_D0120031 zh!"消防設備師及消防設備士管理辦法" (law_D0120001.nodes (7, 0)) = true := by decide +kernel

/-- 稅捐稽徵法 第 5-1 條：《電子票證發行管理條例》已廢止 -/
theorem m_b8ad9ca05c : namesRepealed law_G0380207 zh!"電子票證發行管理條例" (law_G0340001.nodes (5, 1)) = true := by decide +kernel

/-- 期貨交易法 第 28 條：《國外期貨交易法》已廢止 -/
theorem m_90b13e32bd : namesRepealed law_G0400102 zh!"國外期貨交易法" (law_G0400100.nodes (28, 0)) = true := by decide +kernel

/-- 律師法 第 116 條：《律師聘僱外國人許可及管理辦法》已廢止 -/
theorem m_e9255d56aa : namesRepealed law_I0020011 zh!"律師聘僱外國人許可及管理辦法" (law_I0020006.nodes (116, 0)) = true := by decide +kernel

/-- 專利審查官資格條例 第 3 條：《技術人員任用條例》已廢止 -/
theorem m_9a514e6133 : namesRepealed law_S0020029 zh!"技術人員任用條例" (law_J0070009.nodes (3, 0)) = true := by decide +kernel

/-- 交通部公路總局各區監理所組織通則 第 8 條：《派用人員派用條例》已廢止 -/
theorem m_e697707e44 : namesRepealed law_S0020016 zh!"派用人員派用條例" (law_K0000061.nodes (8, 0)) = true := by decide +kernel

/-- 交通部基隆港務局船舶管理所組織條例 第 1 條：《交通部基隆港務局組織條例》已廢止 -/
theorem m_c86d829089 : namesRepealed law_K0000063 zh!"交通部基隆港務局組織條例" (law_K0000067.nodes (1, 0)) = true := by decide +kernel

/-- 交通部臺中港務局港埠工程處組織條例 第 1 條：《交通部臺中港務局組織條例》已廢止 -/
theorem m_8b59146d1d : namesRepealed law_K0000070 zh!"交通部臺中港務局組織條例" (law_K0000072.nodes (1, 0)) = true := by decide +kernel

/-- 交通部高雄港務局各地辦事處組織通則 第 1 條：《交通部高雄港務局組織條例》已廢止 -/
theorem m_6f2a2609f1 : namesRepealed law_K0000074 zh!"交通部高雄港務局組織條例" (law_K0000077.nodes (1, 0)) = true := by decide +kernel

/-- 交通部高雄港務局港埠工程處組織條例 第 1 條：《交通部高雄港務局組織條例》已廢止 -/
theorem m_06106205a6 : namesRepealed law_K0000074 zh!"交通部高雄港務局組織條例" (law_K0000082.nodes (1, 0)) = true := by decide +kernel

/-- 藥事法 第 13 條：《醫療器材管理辦法》已廢止 -/
theorem m_2242810655 : namesRepealed law_L0030054 zh!"醫療器材管理辦法" (law_L0030001.nodes (13, 0)) = true := by decide +kernel

/-- 廢棄物清理法 第 8 條：《促進產業升級條例》已廢止 -/
theorem m_b598a711a3 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_O0050001.nodes (8, 0)) = true := by decide +kernel

/-- 公教人員保險法 第 21 條：《私立學校教職員保險條例》已廢止 -/
theorem m_4d15e67fe6 : namesRepealed law_H0150013 zh!"私立學校教職員保險條例" (law_S0070001.nodes (21, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例 第 2 條：《公務人員退休法》已廢止 -/
theorem m_95becf22c7 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080016.nodes (2, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例 第 19 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_8726e37bdc : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080016.nodes (19, 0)) = true := by decide +kernel

/-- 行政院功能業務與組織調整條例 第 11 條：《公務人員退休法》已廢止 -/
theorem m_85646c3c23 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_A0010091.nodes (11, 0)) = true := by decide +kernel

/-- 幼兒教育及照顧法 第 48 條：《少年福利法》已廢止 -/
theorem m_e8ec94c54e : namesRepealed law_D0050024 zh!"少年福利法" (law_H0070031.nodes (48, 0)) = true := by decide +kernel

/-- 公立高級中等以下學校委託私人辦理實驗教育條例 第 14 條：《事務管理規則》已廢止 -/
theorem m_2cfe8908c7 : namesRepealed law_A0030027 zh!"事務管理規則" (law_H0070062.nodes (14, 0)) = true := by decide +kernel

/-- 金融科技發展與創新實驗條例 第 5 條：《電子票證發行管理條例》已廢止 -/
theorem m_f228ad3c8b : namesRepealed law_G0380207 zh!"電子票證發行管理條例" (law_G0380254.nodes (5, 0)) = true := by decide +kernel

/-- 戒嚴時期不當叛亂暨匪諜審判案件受裁判者補償金核發標準 第 10 條：《戡亂時期檢肅匪諜條例》已廢止 -/
theorem m_7622ab18ae : namesRepealed law_C0000012 zh!"戡亂時期檢肅匪諜條例" (law_F0120019.nodes (10, 0)) = true := by decide +kernel

/-- 國家元勛發給特卹金標準 第 1 條：《公務人員撫卹法》已廢止 -/
theorem m_100913f22c : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_A0030010.nodes (1, 0)) = true := by decide +kernel

/-- 教育會法施行細則 第 7 條：《社會教育法》已廢止 -/
theorem m_6d945548ac : namesRepealed law_H0080001 zh!"社會教育法" (law_D0050109.nodes (7, 0)) = true := by decide +kernel

/-- 非都市土地使用管制規則 第 9-1 條：《獎勵投資條例》已廢止 -/
theorem m_48ef816dcc : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_D0060013.nodes (9, 1)) = true := by decide +kernel

/-- 非都市土地使用管制規則 第 22-2 條：《獎勵投資條例》已廢止 -/
theorem m_e6fd50d2f6 : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_D0060013.nodes (22, 2)) = true := by decide +kernel

/-- 都市計畫法臺灣省施行細則（89.12.29 訂定） 第 22 條：《促進產業升級條例》已廢止 -/
theorem m_a492298575 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_D0070012.nodes (22, 0)) = true := by decide +kernel

/-- 自衛槍枝徵借辦法 第 3 條：《軍事徵用法》已廢止 -/
theorem m_76fa99c704 : namesRepealed law_F0070004 zh!"軍事徵用法" (law_D0080039.nodes (3, 0)) = true := by decide +kernel

/-- 臺灣地區光復初期隨國軍赴大陸地區作戰人員撫慰金發給辦法 第 3 條：《金馬自衛隊員傷亡撫慰金給與辦法》已廢止 -/
theorem m_517a7c683b : namesRepealed law_F0050009 zh!"金馬自衛隊員傷亡撫慰金給與辦法" (law_F0030016.nodes (3, 0)) = true := by decide +kernel

/-- 退伍除役軍官士官退除給與其他現金給與補償金發給辦法 第 2 條：《陸海空軍士官服役條例》已廢止 -/
theorem m_06173e2f11 : namesRepealed law_F0040005 zh!"陸海空軍士官服役條例" (law_F0030034.nodes (2, 0)) = true := by decide +kernel

/-- 退伍除役軍官士官退除給與其他現金給與補償金發給辦法 第 14 條：《學校教職員撫卹條例》已廢止 -/
theorem m_0e39f25bc1 : namesRepealed law_H0150006 zh!"學校教職員撫卹條例" (law_F0030034.nodes (14, 0)) = true := by decide +kernel

/-- 原臺灣省菸酒公賣局現職人員離退辦法 第 4 條：《公務人員資遣給與辦法》已廢止 -/
theorem m_f2355a97b5 : namesRepealed law_S0080003 zh!"公務人員資遣給與辦法" (law_G0330028.nodes (4, 0)) = true := by decide +kernel

/-- 民間機構參與重大公共建設適用投資抵減辦法 第 12 條：《促進產業升級條例》已廢止 -/
theorem m_dc360c1ff7 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_G0340058.nodes (12, 0)) = true := by decide +kernel

/-- 銀行間徵信資料處理交換服務事業許可及管理辦法 第 5 條：《電子票證發行管理條例》已廢止 -/
theorem m_eed79de1d4 : namesRepealed law_G0380207 zh!"電子票證發行管理條例" (law_G0380100.nodes (5, 0)) = true := by decide +kernel

/-- 臺灣省有財產所有權移轉國有及管理機關變更登記作業辦法 第 18 條：《國有財產產籍管理辦法》已廢止 -/
theorem m_14aea846c1 : namesRepealed law_G0370003 zh!"國有財產產籍管理辦法" (law_G0370020.nodes (18, 0)) = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 25 條：《保險公司設立標準》已廢止 -/
theorem m_78856824c2 : namesRepealed law_G0390013 zh!"保險公司設立標準" (law_G0400028.nodes (25, 0)) = true := by decide +kernel

/-- 現職公立學校職員改任換敘辦法 第 2 條：《技術人員任用條例》已廢止 -/
theorem m_f3292caac2 : namesRepealed law_S0020029 zh!"技術人員任用條例" (law_H0150020.nodes (2, 0)) = true := by decide +kernel

/-- 九二一地震災區公有歷史建築管理維護辦法 第 1 條：《九二一震災重建暫行條例》已廢止 -/
theorem m_95b8818382 : namesRepealed law_A0030110 zh!"九二一震災重建暫行條例" (law_H0170028.nodes (1, 0)) = true := by decide +kernel

/-- 行刑累進處遇條例施行細則 第 3 條：《受刑人調查分類辦法》已廢止 -/
theorem m_09559a640d : namesRepealed law_I0040010 zh!"受刑人調查分類辦法" (law_I0040004.nodes (3, 0)) = true := by decide +kernel

/-- 保安處分累進處遇規程 第 17 條：《竊盜犯贓物犯保安處分條例》已廢止 -/
theorem m_c5e10d206d_2 : namesRepealed law_I0030004 zh!"竊盜犯贓物犯保安處分條例" (law_I0040026.nodes (17, 0)) = true := by decide +kernel

/-- 少年矯正學校學生學籍管理辦法 第 6 條：《高級中學學生成績考查辦法》已廢止 -/
theorem m_244da1c8ee : namesRepealed law_H0060007 zh!"高級中學學生成績考查辦法" (law_I0040046.nodes (6, 0)) = true := by decide +kernel

/-- 公營事業移轉民營條例施行細則 第 19 條：《公務人員撫卹法》已廢止 -/
theorem m_e7b50c97a8 : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_J0120045.nodes (19, 0)) = true := by decide +kernel

/-- 公營事業移轉民營條例施行細則 第 19 條：《公務人員退休法》已廢止 -/
theorem m_c9a64c65c1 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_J0120045.nodes (19, 0)) = true := by decide +kernel

/-- 營造業購置自動化設備或技術及防治污染設備或技術適用投資抵減辦法 第 1 條：《促進產業升級條例》已廢止 -/
theorem m_1176634238 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_J0040034.nodes (1, 0)) = true := by decide +kernel

/-- 加油站設置管理規則（91.01.16訂定） 第 7 條：《促進產業升級條例》已廢止 -/
theorem m_978a81ce37 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_J0120032.nodes (7, 0)) = true := by decide +kernel

/-- 交通部廢品處理辦法 第 1 條：《事務管理規則》已廢止 -/
theorem m_1682971e8b : namesRepealed law_A0030027 zh!"事務管理規則" (law_K0020004.nodes (1, 0)) = true := by decide +kernel

/-- 工業科學醫療用電波輻射性電機管理辦法 第 6 條：《商品電磁相容性管理辦法》已廢止 -/
theorem m_d9654f7297 : namesRepealed law_J0100017 zh!"商品電磁相容性管理辦法" (law_K0060014.nodes (6, 0)) = true := by decide +kernel

/-- 業餘無線電管理辦法 第 25 條：《電波監理業務管理辦法》已廢止 -/
theorem m_8b18c8416b : namesRepealed law_K0060013 zh!"電波監理業務管理辦法" (law_K0060032.nodes (25, 0)) = true := by decide +kernel

/-- 第二類電信事業管理規則 第 16-1 條：《號碼可攜服務管理辦法》已廢止 -/
theorem m_d4067af6ff : namesRepealed law_K0060070 zh!"號碼可攜服務管理辦法" (law_K0060038.nodes (16, 1)) = true := by decide +kernel

/-- 第二類電信事業管理規則 第 28 條：《號碼可攜服務管理辦法》已廢止 -/
theorem m_bfc8295026 : namesRepealed law_K0060070 zh!"號碼可攜服務管理辦法" (law_K0060038.nodes (28, 0)) = true := by decide +kernel

/-- 衛星通信業務管理規則 第 42 條：《電波監理業務管理辦法》已廢止 -/
theorem m_4f4feb2523 : namesRepealed law_K0060013 zh!"電波監理業務管理辦法" (law_K0060046.nodes (42, 0)) = true := by decide +kernel

/-- 固定通信業務管理規則 第 57 條：《平等接取服務管理辦法》已廢止 -/
theorem m_0d8397f0f3 : namesRepealed law_K0060065 zh!"平等接取服務管理辦法" (law_K0060050.nodes (57, 0)) = true := by decide +kernel

/-- 船舶設備規則 第 216 條：《海水污染管理規則》已廢止 -/
theorem m_f6e16c78eb : namesRepealed law_K0080007 zh!"海水污染管理規則" (law_K0070016.nodes (216, 0)) = true := by decide +kernel

/-- 國營航空站噪音補償金分配及使用辦法 第 3 條：《高級中學法》已廢止 -/
theorem m_fc26ac2d05 : namesRepealed law_H0060001 zh!"高級中學法" (law_K0090038.nodes (3, 0)) = true := by decide +kernel

/-- 山坡地開發利用回饋金繳交辦法 第 7 條：《促進產業升級條例》已廢止 -/
theorem m_b429024af9 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_M0040018.nodes (7, 0)) = true := by decide +kernel

/-- 科學園區廢棄物共同清除處理機構管理辦法 第 8 條：《公民營廢棄物清除處理機構管理輔導辦法》已廢止 -/
theorem m_21933a9555 : namesRepealed law_O0050004 zh!"公民營廢棄物清除處理機構管理輔導辦法" (law_O0050038.nodes (8, 0)) = true := by decide +kernel

/-- 臺灣地區與大陸地區人民關係條例施行細則 第 31 條：《學校教職員撫卹條例》已廢止 -/
theorem m_9b71392dff : namesRepealed law_H0150006 zh!"學校教職員撫卹條例" (law_Q0010002.nodes (31, 0)) = true := by decide +kernel

/-- 公務人員升官等考試法施行細則 第 3 條：《派用人員派用條例》已廢止 -/
theorem m_d7ce098ffc : namesRepealed law_S0020016 zh!"派用人員派用條例" (law_R0030036.nodes (3, 0)) = true := by decide +kernel

/-- 行政、教育、公營事業人員相互轉任採計年資提敘官職等級辦法 第 4 條：《教育專業人員獎懲標準》已廢止 -/
theorem m_f148ec8779 : namesRepealed law_H0150029 zh!"教育專業人員獎懲標準" (law_S0030005.nodes (4, 0)) = true := by decide +kernel

/-- 軍事學校聘任教職員退休辦法 第 1 條：《學校教職員退休條例施行細則》已廢止 -/
theorem m_0f42aeae12 : namesRepealed law_H0150005 zh!"學校教職員退休條例施行細則" (law_S0080017.nodes (1, 0)) = true := by decide +kernel

/-- 金門馬祖東沙南沙地區無法發還土地地價補償辦法 第 2 條：《金門馬祖東沙南沙地區安全及輔導條例》已廢止 -/
theorem m_5890a55093 : namesRepealed law_F0070011 zh!"金門馬祖東沙南沙地區安全及輔導條例" (law_A0030132.nodes (2, 0)) = true := by decide +kernel

/-- 重大投資開發案件都市計畫聯席審議作業辦法 第 4 條：《促進產業升級條例》已廢止 -/
theorem m_a51735062a : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_D0070022.nodes (4, 0)) = true := by decide +kernel

/-- 外籍旅客購買特定貨物申請退還營業稅實施辦法 第 14-1 條：《金融機構對達一定金額以上通貨交易及疑似洗錢交易申報辦法》已廢止 -/
theorem m_7b9ea66174 : namesRepealed law_G0380206 zh!"金融機構對達一定金額以上通貨交易及疑似洗錢交易申報辦法" (law_K0110023.nodes (14, 1)) = true := by decide +kernel

/-- 中央銀行及中央存款保險股份有限公司現職金融檢查人員轉任行政院金融監督管理委員會及所屬機關比照改任官職等級及退撫事項辦法 第 4 條：《公務人員撫卹法》已廢止 -/
theorem m_d5f44a7353 : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_S0080018.nodes (4, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 6 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_24816363ad : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080020.nodes (6, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 27 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_e0bb496bc1 : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080020.nodes (27, 0)) = true := by decide +kernel

/-- 交通部臺中港務局辦事細則 第 6 條：《商港棧埠管理規則》已廢止 -/
theorem m_8b7d756945 : namesRepealed law_K0080008 zh!"商港棧埠管理規則" (law_K0010056.nodes (6, 0)) = true := by decide +kernel

/-- 第一類電信事業微波電臺設置使用管理辦法 第 18 條：《電波監理業務管理辦法》已廢止 -/
theorem m_1b6b52faa3 : namesRepealed law_K0060013 zh!"電波監理業務管理辦法" (law_K0060061.nodes (18, 0)) = true := by decide +kernel

/-- 交通部臺灣鐵路管理局宜蘭工務段辦事細則 第 7 條：《事務管理規則》已廢止 -/
theorem m_32ff31a23a : namesRepealed law_A0030027 zh!"事務管理規則" (law_K0010091.nodes (7, 0)) = true := by decide +kernel

/-- 交通部臺灣鐵路管理局高雄工務段辦事細則 第 7 條：《事務管理規則》已廢止 -/
theorem m_f33aa432c8 : namesRepealed law_A0030027 zh!"事務管理規則" (law_K0010095.nodes (7, 0)) = true := by decide +kernel

/-- 無線寬頻接取業務管理規則 第 51 條：《電信號碼管理辦法》已廢止 -/
theorem m_afd85adcb2 : namesRepealed law_K0060066 zh!"電信號碼管理辦法" (law_K0060080.nodes (51, 0)) = true := by decide +kernel

/-- 資源回收再利用事業購置設備及研究支出適用投資抵減辦法 第 13 條：《促進產業升級條例》已廢止 -/
theorem m_f7c28400c0 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_G0340120.nodes (13, 0)) = true := by decide +kernel

/-- 國民年金法施行細則 第 43-1 條：《學校退休教職員一次退休金優惠存款辦法》已廢止 -/
theorem m_ad9e4b9cb4 : namesRepealed law_G0380022 zh!"學校退休教職員一次退休金優惠存款辦法" (law_D0050167.nodes (43, 1)) = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 1 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem m_c478bcb9e2 : namesRepealed law_A0030237 zh!"莫拉克颱風災後重建特別條例" (law_D0070184.nodes (1, 0)) = true := by decide +kernel

/-- 中央健康保險局現職人員轉任行政院衛生署中央健康保險局比照改任官職等級及退撫事項辦法 第 4 條：《公務人員退休法》已廢止 -/
theorem m_957407e48b : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080027.nodes (4, 0)) = true := by decide +kernel

/-- 中央政府機關員額管理辦法 第 14 條：《臺灣省政府功能業務與組織調整暫行條例》已廢止 -/
theorem m_820ae506ec : namesRepealed law_A0040012 zh!"臺灣省政府功能業務與組織調整暫行條例" (law_S0110040.nodes (14, 0)) = true := by decide +kernel

/-- 交通部民用航空局及所屬改制機場公司之航空站隨同轉調繼續任用人員人事管理辦法 第 7 條：《公務人員撫卹法》已廢止 -/
theorem m_72428e5912 : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_K0090073.nodes (7, 0)) = true := by decide +kernel

/-- 行政院功能業務與組織調整暫行條例施行期間各機關依組織法規聘任人員權益保障處理辦法 第 5 條：《公務人員退休法》已廢止 -/
theorem m_c0f06c5512 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0110041.nodes (5, 0)) = true := by decide +kernel

/-- 加氣站設置管理規則（91.01.16訂定） 第 6 條：《促進產業升級條例》已廢止 -/
theorem m_b35e93cbfe : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_J0120052.nodes (6, 0)) = true := by decide +kernel

/-- 政府各機關協助國家情報工作應配合事項辦法 第 15 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_67efb383be : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_A0020154.nodes (15, 0)) = true := by decide +kernel

/-- 高級中等學校幼兒保育相關學程及科認定標準 第 2 條：《職業學校法》已廢止 -/
theorem m_2191e3b78b : namesRepealed law_H0040006 zh!"職業學校法" (law_H0070051.nodes (2, 0)) = true := by decide +kernel

/-- 藥物優良製造準則 第 62 條：《醫療器材管理辦法》已廢止 -/
theorem m_bb84d7fa2d : namesRepealed law_L0030054 zh!"醫療器材管理辦法" (law_L0030073.nodes (62, 0)) = true := by decide +kernel

/-- 行動寬頻業務管理規則 第 80 條：《號碼可攜服務管理辦法》已廢止 -/
theorem m_cda99187a7 : namesRepealed law_K0060070 zh!"號碼可攜服務管理辦法" (law_K0060091.nodes (80, 0)) = true := by decide +kernel

/-- 政府機關（構）改制行政法人隨同移轉繼續任用人員人事管理辦法 第 7 條：《公務人員退休法》已廢止 -/
theorem m_200106de29 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0020058.nodes (7, 0)) = true := by decide +kernel

/-- 勞工保險監理委員會現職人員轉任勞動部暨勞工保險局現職人員轉任勞動部勞工保險局、勞動部職業安全衛生署與勞動部勞動基金運用局比照改任官職等級及退撫事項辦法 第 4 條：《公務人員撫卹法》已廢止 -/
theorem m_6c3d41fc16 : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_S0080031.nodes (4, 0)) = true := by decide +kernel

/-- 現役軍人營區在職專班招生辦法 第 1 條：《推動募兵制暫行條例》已廢止 -/
theorem m_389f42f7bc : namesRepealed law_F0040030 zh!"推動募兵制暫行條例" (law_F0080018.nodes (1, 0)) = true := by decide +kernel

/-- 公設電視事業設立許可辦法 第 13 條：《無線電頻率使用費收費標準》已廢止 -/
theorem m_814e84857f : namesRepealed law_K0060081 zh!"無線電頻率使用費收費標準" (law_P0050066.nodes (13, 0)) = true := by decide +kernel

/-- 公務人員退休資遣撫卹法施行細則 第 11 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_d77e54d631 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_S0080035.nodes (11, 0)) = true := by decide +kernel

/-- 公務人員退休資遣撫卹法施行細則 第 52 條：《公務人員退休法》已廢止 -/
theorem m_06cfe20f79 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080035.nodes (52, 0)) = true := by decide +kernel

/-- 產業園區閒置土地認定與輔導使用及強制拍賣辦法 第 2 條：《促進產業升級條例》已廢止 -/
theorem m_ad724ae706 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_J0030137.nodes (2, 0)) = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 14 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_ee8880b8a3 : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_H0150051.nodes (14, 0)) = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 34 條：《學校教職員退休條例》已廢止 -/
theorem m_029e2b4812 : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_H0150051.nodes (34, 0)) = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 100 條：《學校教職員退休條例》已廢止 -/
theorem m_e4bf53c027 : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_H0150051.nodes (100, 0)) = true := by decide +kernel

/-- 文化部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem m_3939cf3df8 : namesRepealed law_L0050039 zh!"嚴重特殊傳染性肺炎防治及紓困振興特別條例" (law_H0170156.nodes (1, 0)) = true := by decide +kernel

/-- 交通部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem m_742cff482a : namesRepealed law_L0050039 zh!"嚴重特殊傳染性肺炎防治及紓困振興特別條例" (law_K0020068.nodes (1, 0)) = true := by decide +kernel

/-- 財政部對受嚴重特殊傳染性肺炎影響發生營運困難公益彩券經銷商紓困辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem m_d6088cf539 : namesRepealed law_L0050039 zh!"嚴重特殊傳染性肺炎防治及紓困振興特別條例" (law_G0320035.nodes (1, 0)) = true := by decide +kernel

/-- 淘汰老舊機車補助辦法 第 4 條：《機車汰舊換新補助辦法》已廢止 -/
theorem m_246b36b951 : namesRepealed law_O0020123 zh!"機車汰舊換新補助辦法" (law_O0020130.nodes (4, 0)) = true := by decide +kernel

/-- 經濟部推動產業及中小企業升級轉型辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem m_b3e59776a6 : namesRepealed law_A0030343 zh!"疫後強化經濟與社會韌性及全民共享經濟成果特別條例" (law_J0030156.nodes (1, 0)) = true := by decide +kernel

/-- 交通部加速擴大吸引國際觀光客獎勵補助辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem m_b39fe55cec : namesRepealed law_A0030343 zh!"疫後強化經濟與社會韌性及全民共享經濟成果特別條例" (law_K0110051.nodes (1, 0)) = true := by decide +kernel

/-- 加氫站銷售氫燃料經營許可管理辦法 第 10 條：《獎勵投資條例》已廢止 -/
theorem m_06c24130ab : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_J0130098.nodes (10, 0)) = true := by decide +kernel

/-- 保險業資本適足性管理辦法 第 5 條：「第一百四十三之四第三項」少了「條」字 -/
theorem w_ee092479bd : hasMissingWord (law_G0390051.lines (5, 0)) zh!"第一百四十三之四第三項" zh!"第一百四十三條之四第三項" = true := by decide +kernel

/-- 消費者債務清理條例施行細則 第 14 條：「第十九第二項」少了「條」字 -/
theorem w_2339676028 : hasMissingWord (law_B0010045.lines (14, 0)) zh!"第十九第二項" zh!"第十九條第二項" = true := by decide +kernel

/-- 境外結構型商品管理規則 第 1 條：「第一百四十六第六項」少了「條」字 -/
theorem w_c9a5804918 : hasMissingWord (law_G0380212.lines (1, 0)) zh!"第一百四十六第六項" zh!"第一百四十六條第六項" = true := by decide +kernel

/-- 商港區域特定範圍內遙控無人機飛航活動申請及管理辦法 第 5 條：「笫三條」把「第」寫成「笫」 -/
theorem w_18e672426d : hasMissingWord (law_K0080041.lines (5, 0)) zh!"笫三條" zh!"第三條" = true := by decide +kernel
end TaiwanLaw.Statutes
