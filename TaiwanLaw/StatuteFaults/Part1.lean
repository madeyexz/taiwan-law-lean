-- Written by scripts/statutes.py from the Laws & Regulations Database. Do not edit.
import TaiwanLaw.StatuteFaults.Data

set_option maxRecDepth 100000

namespace TaiwanLaw.Statutes

/-- Lean reads the same paragraphs, items and sub-items from 《中華民國憲法》 as the script. -/
theorem parse_A0000001 : law_A0000001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《宣告動員戡亂時期終止》 as the script. -/
theorem parse_A0000017 : law_A0000017.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《司法院組織法》 as the script. -/
theorem parse_A0010051 : law_A0010051.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((12, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行政院功能業務與組織調整條例》 as the script. -/
theorem parse_A0010091 : law_A0010091.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((11, 0), false, [[0, 0, 0], [], []]), ((12, 0), false, [[], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《政府各機關協助國家情報工作應配合事項辦法》 as the script. -/
theorem parse_A0020154 : law_A0020154.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0]]), ((15, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國家安全法施行細則》 as the script. -/
theorem parse_A0030029 : law_A0030029.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((12, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《金門馬祖東沙南沙地區無法發還土地地價補償辦法》 as the script. -/
theorem parse_A0030132 : law_A0030132.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《法官法》 as the script. -/
theorem parse_A0030243 : law_A0030243.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《法官法施行細則》 as the script. -/
theorem parse_A0030268 : law_A0030268.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((32, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國民法官法》 as the script. -/
theorem parse_A0030320 : law_A0030320.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公證法》 as the script. -/
theorem parse_B0010010 : law_B0010010.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((107, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《消費者債務清理條例施行細則》 as the script. -/
theorem parse_B0010045 : law_B0010045.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[]]), ((14, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《組織犯罪防制條例》 as the script. -/
theorem parse_C0000013 : law_C0000013.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[], [0, 0, 0, 0], [], [0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《少年事件處理法》 as the script. -/
theorem parse_C0010011 : law_C0010011.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((85, 1), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國民法官選任辦法》 as the script. -/
theorem parse_C0010043 : law_C0010043.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((26, 0), false, [[], [], [], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《內政部國家公園署太魯閣國家公園管理處辦事細則》 as the script. -/
theorem parse_D0010135 : law_D0010135.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《政治獻金法》 as the script. -/
theorem parse_D0020049 : law_D0020049.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《服兵役役男家屬生活扶助實施辦法》 as the script. -/
theorem parse_D0040032 : law_D0040032.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[], [0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《教育會法施行細則》 as the script. -/
theorem parse_D0050109 : law_D0050109.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《衛生福利部因應疫後補助國民年金保險費辦法》 as the script. -/
theorem parse_D0050211 : law_D0050211.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《平均地權條例施行細則》 as the script. -/
theorem parse_D0060010 : law_D0060010.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((33, 0), false, [[0, 0, 0, 0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《土地徵收未受領補償費保管辦法》 as the script. -/
theorem parse_D0060060 : law_D0060060.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國土測繪成果資料收費標準》 as the script. -/
theorem parse_D0060114 : law_D0060114.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《重大投資開發案件都市計畫聯席審議作業辦法》 as the script. -/
theorem parse_D0070022 : law_D0070022.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[2, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《建築技術規則建築設備編》 as the script. -/
theorem parse_D0070117 : law_D0070117.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((51, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《內政部對中產以下自用住宅貸款戶支持辦法》 as the script. -/
theorem parse_D0070301 : law_D0070301.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《當舖業法》 as the script. -/
theorem parse_D0080075 : law_D0080075.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《個人生物特徵識別資料蒐集管理及運用辦法》 as the script. -/
theorem parse_D0080173 : law_D0080173.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《災害防救法》 as the script. -/
theorem parse_D0120014 : law_D0120014.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[2, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《原住民族委員會對受嚴重特殊傳染性肺炎影響原住民族產業事業振興辦法》 as the script. -/
theorem parse_D0130044 : law_D0130044.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《軍人撫卹條例》 as the script. -/
theorem parse_F0050003 : law_F0050003.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((18, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《海上捕獲條例》 as the script. -/
theorem parse_F0120006 : law_F0120006.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((38, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國軍退除役官兵輔導條例》 as the script. -/
theorem parse_F0150001 : law_F0150001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((24, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《全民共享經濟成果普發現金辦法》 as the script. -/
theorem parse_G0320037 : law_G0320037.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《所得稅法施行細則》 as the script. -/
theorem parse_G0340004 : law_G0340004.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((85, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《遺產及贈與稅法》 as the script. -/
theorem parse_G0340072 : law_G0340072.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((57, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《所得基本稅額條例施行細則》 as the script. -/
theorem parse_G0340116 : law_G0340116.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[], [], [], [], [], [], [], [0, 0, 0], [], [], [], []]), ((10, 0), false, [[], [0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《租稅協定稅務用途資訊交換作業辦法》 as the script. -/
theorem parse_G0340148 : law_G0340148.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《進出口貨物查驗準則》 as the script. -/
theorem parse_G0350013 : law_G0350013.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國有財產法》 as the script. -/
theorem parse_G0370001 : law_G0370001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((52, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《存款保險條例》 as the script. -/
theorem parse_G0380039 : law_G0380039.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((17, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《銀行間徵信資料處理交換服務事業許可及管理辦法》 as the script. -/
theorem parse_G0380100 : law_G0380100.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《不動產證券化條例》 as the script. -/
theorem parse_G0380169 : law_G0380169.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《與境外機構合作或協助境外機構於我國境內從事電子支付機構業務相關行為管理辦法》 as the script. -/
theorem parse_G0380239 : law_G0380239.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[], [0, 0], [0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《保險業辦理國外投資管理辦法》 as the script. -/
theorem parse_G0390020 : law_G0390020.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((13, 1), false, [[2, 0, 0, 0, 3, 0, 0], [0, 0, 0], []]), ((13, 3), false, [[10, 4, 0, 2, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《證券交易法》 as the script. -/
theorem parse_G0400001 : law_G0400001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[], [], []]), ((36, 0), false, [[0, 0, 0], [], [0, 0], [], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《期貨交易法》 as the script. -/
theorem parse_G0400100 : law_G0400100.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((28, 0), false, [[0, 0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《證券投資信託及顧問法》 as the script. -/
theorem parse_G0400121 : law_G0400121.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]]), ((7, 0), false, [[], [], []]), ((9, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《教育部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法》 as the script. -/
theorem parse_H0010068 : law_H0010068.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《高級中等以下學校教師解聘不續聘停聘或資遣辦法》 as the script. -/
theorem parse_H0060087 : law_H0060087.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((13, 0), false, [[], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《高級中等學校幼兒保育相關學程及科認定標準》 as the script. -/
theorem parse_H0070051 : law_H0070051.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《教保服務人員條例》 as the script. -/
theorem parse_H0070071 : law_H0070071.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((21, 0), false, [[], [], []]), ((28, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《特殊教育學校設立變更停辦合併及人員編制標準》 as the script. -/
theorem parse_H0080034 : law_H0080034.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 2, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《教育人員任用條例》 as the script. -/
theorem parse_H0150017 : law_H0150017.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((21, 0), false, [[], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《教師待遇條例》 as the script. -/
theorem parse_H0150046 : law_H0150046.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《文化資產保存法》 as the script. -/
theorem parse_H0170001 : law_H0170001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《九二一地震災區公有歷史建築管理維護辦法》 as the script. -/
theorem parse_H0170028 : law_H0170028.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國立故宮博物院組織法》 as the script. -/
theorem parse_H0190006 : law_H0190006.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《保安處分執行法》 as the script. -/
theorem parse_I0030002 : law_I0030002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((85, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《監獄行刑法》 as the script. -/
theorem parse_I0040001 : law_I0040001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[], []]), ((39, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《保安處分累進處遇規程》 as the script. -/
theorem parse_I0040026 : law_I0040026.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((14, 0), false, [[]]), ((17, 0), false, [[0, 0, 0, 0, 0], [0, 0, 0, 0, 0]]), ((18, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《犯罪被害人權益保障法》 as the script. -/
theorem parse_I0050005 : law_I0050005.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[2, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《礦業法》 as the script. -/
theorem parse_J0020001 : law_J0020001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[]]), ((81, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《輸配電設備裝置規則》 as the script. -/
theorem parse_J0030019 : law_J0030019.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[0, 0, 0, 0, 0, 2, 0, 6, 0, 0, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 0, 0, 2, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《興辦工業人使用毗連非都市土地擴展計畫申請審查辦法》 as the script. -/
theorem parse_J0030099 : law_J0030099.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《產業園區閒置土地認定與輔導使用及強制拍賣辦法》 as the script. -/
theorem parse_J0030137 : law_J0030137.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《經濟部推動產業及中小企業升級轉型辦法》 as the script. -/
theorem parse_J0030156 : law_J0030156.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《商標法》 as the script. -/
theorem parse_J0070001 : law_J0070001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((106, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《專利電子申請及電子送達實施辦法》 as the script. -/
theorem parse_J0070037 : law_J0070037.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《河川管理辦法》 as the script. -/
theorem parse_J0110029 : law_J0110029.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《漁業動力用油優惠油價標準》 as the script. -/
theorem parse_J0120035 : law_J0120035.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((13, 0), false, [[7, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《再生能源發展條例》 as the script. -/
theorem parse_J0130032 : law_J0130032.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((13, 0), false, [[0, 0, 0, 0], [], []]), ((14, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《離岸風力發電示範獎勵辦法》 as the script. -/
theorem parse_J0130063 : law_J0130063.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((14, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中小企業發展條例》 as the script. -/
theorem parse_J0140001 : law_J0140001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《因應嚴重特殊傳染性肺炎振興五倍券發放辦法》 as the script. -/
theorem parse_J0140020 : law_J0140020.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《放射性物料管理法》 as the script. -/
theorem parse_J0160015 : law_J0160015.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《戰區軍郵設置辦法》 as the script. -/
theorem parse_K0000008 : law_K0000008.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((15, 0), false, [[0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部基隆港務局棧埠管理處組織條例》 as the script. -/
theorem parse_K0000064 : law_K0000064.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部基隆港務局蘇澳港分局組織條例》 as the script. -/
theorem parse_K0000068 : law_K0000068.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺中港務局船舶機械修造工廠組織條例》 as the script. -/
theorem parse_K0000073 : law_K0000073.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部高雄港務局安平港分局組織條例》 as the script. -/
theorem parse_K0000078 : law_K0000078.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部民用航空局所屬航空站組織通則》 as the script. -/
theorem parse_K0000083 : law_K0000083.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((11, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺中港務局船舶機械修造工廠辦事細則》 as the script. -/
theorem parse_K0010057 : law_K0010057.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺灣鐵路管理局臺北工務段辦事細則》 as the script. -/
theorem parse_K0010092 : law_K0010092.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺灣鐵路管理局花蓮工務段辦事細則》 as the script. -/
theorem parse_K0010096 : law_K0010096.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部所屬郵電事業人員退休規則》 as the script. -/
theorem parse_K0020009 : law_K0020009.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 1), false, [[]]), ((12, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《鐵路法》 as the script. -/
theorem parse_K0030001 : law_K0030001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[]]), ((74, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《汽車運輸業管理規則》 as the script. -/
theorem parse_K0040003 : law_K0040003.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((98, 0), false, [[], [], []]), ((140, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公路通行費徵收管理辦法》 as the script. -/
theorem parse_K0040047 : law_K0040047.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《電視增力機變頻機及社區共同天線電視設備設立辦法》 as the script. -/
theorem parse_K0060016 : law_K0060016.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《業餘無線電管理辦法》 as the script. -/
theorem parse_K0060032 : law_K0060032.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]), ((25, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《衛星通信業務管理規則》 as the script. -/
theorem parse_K0060046 : law_K0060046.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]), ((42, 0), false, [[], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《第一類電信事業微波電臺設置使用管理辦法》 as the script. -/
theorem parse_K0060061 : law_K0060061.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((18, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《電信管理法》 as the script. -/
theorem parse_K0060111 : law_K0060111.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《業餘無線電人員及電臺管理辦法》 as the script. -/
theorem parse_K0060145 : law_K0060145.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《引水法》 as the script. -/
theorem parse_K0070028 : law_K0070028.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《船員法》 as the script. -/
theorem parse_K0070042 : law_K0070042.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《商港區域特定範圍內遙控無人機飛航活動申請及管理辦法》 as the script. -/
theorem parse_K0080041 : law_K0080041.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《航空產品與其各項裝備及零組件適航檢定管理規則》 as the script. -/
theorem parse_K0090037 : law_K0090037.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《民宿管理辦法》 as the script. -/
theorem parse_K0110012 : law_K0110012.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[], [0, 0, 0], [0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《大眾捷運法》 as the script. -/
theorem parse_K0120001 : law_K0120001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[], [0, 0, 0], [], [], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《醫療法》 as the script. -/
theorem parse_L0020021 : law_L0020021.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《緊急醫療救護法》 as the script. -/
theorem parse_L0020045 : law_L0020045.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[]]), ((41, 0), false, [[0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《救護車裝備標準及管理辦法》 as the script. -/
theorem parse_L0020145 : law_L0020145.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《齒模製造技術員從業管理辦法》 as the script. -/
theorem parse_L0020161 : law_L0020161.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《藥事法》 as the script. -/
theorem parse_L0030001 : law_L0030001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[]]), ((13, 0), false, [[], []]), ((80, 0), false, [[0, 0, 0, 0, 0, 0], [], []]), ((97, 1), false, [[], []]), ((104, 2), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《藥劑生資格及管理辦法》 as the script. -/
theorem parse_L0030020 : law_L0030020.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《化粧品優良製造準則》 as the script. -/
theorem parse_L0030105 : law_L0030105.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《食品安全衛生管理法》 as the script. -/
theorem parse_L0040001 : law_L0040001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((11, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法》 as the script. -/
theorem parse_L0050043 : law_L0050043.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《農業發展條例》 as the script. -/
theorem parse_M0020001 : law_M0020001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((11, 0), false, [[]]), ((12, 0), false, [[], [], [], [0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《山坡地開發利用回饋金繳交辦法》 as the script. -/
theorem parse_M0040018 : law_M0040018.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《基因轉殖水產動植物田間試驗管理規則》 as the script. -/
theorem parse_M0050039 : law_M0050039.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《畜牧法》 as the script. -/
theorem parse_M0060023 : law_M0060023.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((22, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《金融機構承受災區放款擔保品全部毀損或滅失補助辦法》 as the script. -/
theorem parse_M0070063 : law_M0070063.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《農田水利會人事管理規則》 as the script. -/
theorem parse_M0100002 : law_M0100002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((78, 0), false, [[0, 0], [0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《外送員權益保障及外送平臺管理法》 as the script. -/
theorem parse_N0020024 : law_N0020024.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《職業安全衛生法》 as the script. -/
theorem parse_N0060001 : law_N0060001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《勞動檢查員遴用及專業訓練辦法》 as the script. -/
theorem parse_N0070006 : law_N0070006.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中高齡者及高齡者就業促進法》 as the script. -/
theorem parse_N0090055 : law_N0090055.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《氟氯烴管理辦法》 as the script. -/
theorem parse_O0020052 : law_O0020052.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《蒙特婁議定書列管化學物質管理辦法》 as the script. -/
theorem parse_O0020074 : law_O0020074.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《老舊車輛汰舊換新空氣污染物減量補助辦法》 as the script. -/
theorem parse_O0020134 : law_O0020134.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《海洋污染防治法施行細則》 as the script. -/
theorem parse_O0040027 : law_O0040027.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((16, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《一般廢棄物回收清除處理辦法》 as the script. -/
theorem parse_O0050024 : law_O0050024.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 4, 0, 4, 0, 0, 0, 0, 0, 0, 0, 3, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《廢照明光源回收貯存清除處理方法及設施標準》 as the script. -/
theorem parse_O0050056 : law_O0050056.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《電影法》 as the script. -/
theorem parse_P0040002 : law_P0040002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公設電視事業設立許可辦法》 as the script. -/
theorem parse_P0050066 : law_P0050066.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((13, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《香港澳門關係條例》 as the script. -/
theorem parse_Q0010003 : law_Q0010003.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[]]), ((21, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公務人員升官等考試法施行細則》 as the script. -/
theorem parse_R0030036 : law_R0030036.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[]]), ((4, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《專門職業及技術人員普通考試記帳士考試規則》 as the script. -/
theorem parse_R0040053 : law_R0040053.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[1, 4], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則》 as the script. -/
theorem parse_R0040065 : law_R0040065.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《聘用人員聘用條例施行細則》 as the script. -/
theorem parse_S0020015 : law_S0020015.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《警正警察人員晉升警監官等訓練辦法》 as the script. -/
theorem parse_S0020056 : law_S0020056.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((19, 0), false, [[], [0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公務人員加給給與辦法》 as the script. -/
theorem parse_S0030007 : law_S0030007.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公教人員保險法施行細則》 as the script. -/
theorem parse_S0070002 : law_S0070002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((71, 0), false, [[0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中央銀行及中央存款保險股份有限公司現職金融檢查人員轉任行政院金融監督管理委員會及所屬機關比照改任官職等級及退撫事項辦法》 as the script. -/
theorem parse_S0080018 : law_S0080018.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[], [0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中央健康保險局現職人員轉任行政院衛生署中央健康保險局比照改任官職等級及退撫事項辦法》 as the script. -/
theorem parse_S0080027 : law_S0080027.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[], [0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《退休公務人員一次退休金與養老給付優惠存款辦法（107.03.21訂定）》 as the script. -/
theorem parse_S0080036 : law_S0080036.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0], [0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行政院及所屬各級機關精簡人員優惠退離辦法》 as the script. -/
theorem parse_S0110039 : law_S0110039.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[], [], [], [], [], []])] := by decide +kernel

/-- 國民大會組織法 第 1 條：《中華民國憲法增修條文》第 1 條只有 2 項，沒有第 4 項 -/
theorem f_9dc53b32b0 : proved .noParagraph [(law_A0000002, .para 1 0 4)] = true := by decide +kernel

/-- 法官學院組織法 第 1 條：《司法院組織法》沒有第 22-1 條 -/
theorem f_6da1d437e6 : proved .noArticle [(law_A0010051, .art 22 1 false)] = true := by decide +kernel

/-- 國民大會同意權行使法 第 2 條：《中華民國憲法增修條文》沒有第 14 條 -/
theorem f_bd460dbb0b : proved .noArticle [(law_A0000002, .para 14 0 2)] = true := by decide +kernel

/-- 證人保護法 第 2 條：《槍砲彈藥刀械管制條例》第 11 條已刪除 -/
theorem f_37b8c11f52 : proved .deletedArticle [(law_D0080047, .para 11 0 4)] = true := by decide +kernel

/-- 證人保護法 第 2 條：《公職人員選舉罷免法》第 91 條第 1 項沒有分款，沒有第 1 款 -/
theorem f_845cc167b8 : proved .noItem [(law_D0020010, .item 91 0 1 1)] = true := by decide +kernel

/-- 證人保護法 第 2 條：《組織犯罪防制條例》第 3 條只有 5 項，沒有第 8 項 -/
theorem f_2b7f405dde : proved .noParagraph [(law_C0000013, .para 3 0 8)] = true := by decide +kernel

/-- 刑事訴訟法 第 284-1 條：《洗錢防制法》沒有第 15-1 條 -/
theorem f_099a52c022 : proved .noArticle [(law_G0380131, .art 15 1 false)] = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 3 條：《懲治叛亂條例》已廢止 -/
theorem f_303a1b31f0 : proved .repealedLaw [(law_C0000010, .art 2 0 false)] = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 3 條：《陸海空軍刑法》沒有第 84 條 -/
theorem f_44808e9841 : proved .noArticle [(law_F0120001, .art 84 0 false)] = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_700df2214a : proved .repealedLaw [(law_C0000005, .art 2 0 false)] = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_cf88a7d6a7 : proved .repealedLaw [(law_C0000005, .art 6 0 true)] = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_8f591bda40 : proved .repealedLaw [(law_C0000005, .art 2 0 false)] = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 4 條：《懲治叛亂條例》已廢止 -/
theorem f_79b3038092 : proved .repealedLaw [(law_C0000010, .art 7 0 true)] = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_5113772c78 : proved .repealedLaw [(law_C0000005, .art 3 0 true)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_385a2c02c2 : proved .repealedLaw [(law_C0000005, .para 2 0 1)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_cefcdb7705 : proved .repealedLaw [(law_C0000005, .para 3 0 2)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_5ce482996e : proved .repealedLaw [(law_C0000005, .para 5 0 1)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《妨害國家總動員懲罰暫行條例》已廢止 -/
theorem f_a280700130 : proved .repealedLaw [(law_C0000004, .item 5 0 1 1)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_df748b15cd : proved .repealedLaw [(law_C0000005, .para 4 0 2)] = true := by decide +kernel

/-- 觀察勒戒處分執行條例 第 15 條：《監獄行刑法》沒有第 26-1 條 -/
theorem f_bdb567dac4 : proved .noArticle [(law_I0040001, .art 26 1 false)] = true := by decide +kernel

/-- 內政部消防署組織條例 第 1 條：《內政部組織法》沒有第 5-1 條 -/
theorem f_b0518f3a54 : proved .noArticle [(law_D0000001, .art 5 1 false)] = true := by decide +kernel

/-- 土地法 第 120 條：《民法》第 845 條已刪除 -/
theorem f_b5900f5d9b : proved .deletedArticle [(law_B0000001, .art 845 0 false)] = true := by decide +kernel

/-- 都市更新條例 第 34 條：《都市更新條例》第 34 條只有 3 款，沒有第 13 款 -/
theorem f_1ff44e18d0 : proved .noItem [(law_D0070008, .item 34 0 1 13), (law_D0070008, .item 34 0 1 13)] = true := by decide +kernel

/-- 關務人員人事條例 第 5 條：《公務人員任用法》第 17 條第 2 項只有 2 款，沒有第 5 款 -/
theorem f_2cf43f9dbd : proved .noItem [(law_S0020001, .item 17 0 2 5)] = true := by decide +kernel

/-- 銀行法 第 108 條：前3項，但前面沒有 -/
theorem f_970d423241 : proved .noPrevious [({}, .prev 3 1)] = true := by decide +kernel

/-- 信用合作社法 第 33 條：《公司法》第 419 條已刪除 -/
theorem f_1d4bfc29f0 : proved .deletedArticle [(law_J0080001, .para 419 0 1)] = true := by decide +kernel

/-- 金融控股公司法 第 24 條：《公司法》第 156 條只有 5 項，沒有第 6 項 -/
theorem f_8900b0a4de : proved .noParagraph [(law_J0080001, .para 156 0 6)] = true := by decide +kernel

/-- 金融控股公司法 第 26 條：《公司法》第 163 條只有 1 項，沒有第 2 項 -/
theorem f_9ac394c6bb : proved .noParagraph [(law_J0080001, .para 163 0 2)] = true := by decide +kernel

/-- 行政院金融重建基金設置及管理條例 第 13 條：《存款保險條例》沒有第 15-1 條 -/
theorem f_fa5551aeda : proved .noArticle [(law_G0380039, .art 15 1 false)] = true := by decide +kernel

/-- 證券交易法 第 28-3 條：《公司法》第 278 條已刪除 -/
theorem f_d9d238e36b : proved .deletedArticle [(law_J0080001, .para 278 0 2)] = true := by decide +kernel

/-- 去氧核醣核酸採樣條例 第 5 條：《中華民國刑法》第 184 條只有 4 項，沒有第 5 項 -/
theorem f_ff6ac8b04d : proved .noParagraph [(law_C0000001, .para 184 0 5), (law_D0080186, .para 184 0 5)] = true := by decide +kernel

/-- 監獄行刑法 第 140 條：《性侵害犯罪防治法》沒有第 22-1 條 -/
theorem f_6dd4e1192e : proved .noArticle [(law_D0080079, .art 22 1 false)] = true := by decide +kernel

/-- 公營事業移轉民營條例 第 16 條：《公司法》第 163 條只有 1 項，沒有第 2 項 -/
theorem f_d3805a8768 : proved .noParagraph [(law_J0080001, .para 163 0 2)] = true := by decide +kernel

/-- 商標法 第 50 條：《商標法》第 106 條只有 2 項，沒有第 3 項 -/
theorem f_c027179f9a : proved .noParagraph [(law_J0070001, .para 106 0 3)] = true := by decide +kernel

/-- 專利審查官資格條例 第 5 條：《技術人員任用條例》已廢止 -/
theorem f_db17d07126 : proved .repealedLaw [(law_S0020029, .art 5 0 false)] = true := by decide +kernel

/-- 交通部運輸研究所組織條例 第 1 條：《交通部組織法》沒有第 18 條 -/
theorem f_eac687fdc7 : proved .noArticle [(law_K0000001, .art 18 0 false)] = true := by decide +kernel

/-- 交通部基隆港務局船舶機械修造工廠組織條例 第 1 條：《交通部基隆港務局組織條例》已廢止 -/
theorem f_3e021f42ef : proved .repealedLaw [(law_K0000063, .art 15 0 false)] = true := by decide +kernel

/-- 交通部臺中港務局棧埠管理處組織條例 第 1 條：《交通部臺中港務局組織條例》已廢止 -/
theorem f_a19a4cf30d : proved .repealedLaw [(law_K0000070, .art 15 0 false)] = true := by decide +kernel

/-- 交通部高雄港務局船舶機械修造工廠組織條例 第 1 條：《交通部高雄港務局組織條例》已廢止 -/
theorem f_08fca9af6e : proved .repealedLaw [(law_K0000074, .art 15 0 false)] = true := by decide +kernel

/-- 交通部花蓮港務局港埠工程處組織條例 第 1 條：《交通部花蓮港務局組織條例》已廢止 -/
theorem f_9f9fe794cf : proved .repealedLaw [(law_K0000079, .art 14 0 false)] = true := by decide +kernel

/-- 醫事放射師法 第 42 條：《醫事放射師法》第 22 條只有 2 項，沒有第 3 項 -/
theorem f_28f60eae50 : proved .noParagraph [(law_L0020089, .para 22 0 3)] = true := by decide +kernel

/-- 會計法 第 44 條：《會計法》第 29 條已刪除 -/
theorem f_57be59577e : proved .deletedArticle [(law_T0030001, .art 29 0 false)] = true := by decide +kernel

/-- 營造業法 第 66 條：《營造業法》第 8 條只有 12 款，沒有第 13 款 -/
theorem f_445d6c6a27 : proved .noItem [(law_D0070110, .item 8 0 1 13)] = true := by decide +kernel

/-- 政務人員退職撫卹條例 第 23 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem f_0e191c5a13 : proved .repealedLaw [(law_S0080004, .art 17 0 false)] = true := by decide +kernel

/-- 所得基本稅額條例 第 9 條：《所得稅法》第 66-3 條已刪除 -/
theorem f_89332dcf78 : proved .deletedArticle [(law_G0340003, .art 66 3 false)] = true := by decide +kernel

/-- 中華民國九十六年罪犯減刑條例 第 3 條：《公職人員選舉罷免法》沒有第 87-2 條 -/
theorem f_742233e51e : proved .noArticle [(law_D0020010, .para 87 2 2)] = true := by decide +kernel

/-- 中華民國九十六年罪犯減刑條例 第 3 條：《公職人員選舉罷免法》沒有第 90-2 條 -/
theorem f_08ada931cf : proved .noArticle [(law_D0020010, .art 90 2 false)] = true := by decide +kernel

/-- 中華民國九十六年罪犯減刑條例 第 3 條：《公職人員選舉罷免法》沒有第 91-1 條 -/
theorem f_8b9557d136 : proved .noArticle [(law_D0020010, .para 91 1 1)] = true := by decide +kernel

/-- 行政院功能業務與組織調整條例 第 11 條：《公務人員退休法》已廢止 -/
theorem f_d4b59b7130 : proved .repealedLaw [(law_S0080001, .item 4 0 1 2)] = true := by decide +kernel

/-- 天然氣事業法 第 59 條：《天然氣事業法》第 59 條只有 1 項，沒有第 3 項 -/
theorem f_1d1dc66d0c : proved .noParagraph [(law_J0130045, .para 59 0 3)] = true := by decide +kernel

/-- 幼兒教育及照顧法 第 25 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_f16cb7f7b2 : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 幼兒教育及照顧法 第 25 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_2695487db7 : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 國營港務股份有限公司設置條例 第 12 條：《公務人員退休法》已廢止 -/
theorem f_cddb7a5570 : proved .repealedLaw [(law_S0080001, .para 16 0 2)] = true := by decide +kernel

/-- 公立高級中等以下學校委託私人辦理實驗教育條例 第 5 條：《國民教育法》第 9 條只有 3 項，沒有第 5 項 -/
theorem f_f24cdb53a0 : proved .noParagraph [(law_H0070001, .para 9 0 5)] = true := by decide +kernel

/-- 教保服務人員條例 第 14 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_4f3e5794a1 : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 教保服務人員條例 第 14 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_a61349b5a1 : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 教保服務人員條例 第 14 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_84f169f0c0 : proved .noArticle [(law_H0080067, .para 27 1 7)] = true := by decide +kernel

/-- 金融科技發展與創新實驗條例 第 26 條：《電子票證發行管理條例》已廢止 -/
theorem f_44e146076d : proved .repealedLaw [(law_G0380207, .para 30 0 4)] = true := by decide +kernel

/-- 國防產業發展條例 第 6 條：《國家安全法》沒有第 5-1 條 -/
theorem f_2e277f12d4 : proved .noArticle [(law_A0030028, .art 5 1 false)] = true := by decide +kernel

/-- 國民大會聽取總統國情報告並檢討國是提供建言實施辦法 第 1 條：《中華民國憲法增修條文》第 1 條只有 2 項，沒有第 8 項 -/
theorem f_537a0f4d14 : proved .noParagraph [(law_A0000002, .para 1 0 8)] = true := by decide +kernel

/-- 國民大會補選副總統辦法 第 1 條：《中華民國憲法增修條文》第 1 條只有 2 項，沒有第 3 項 -/
theorem f_167e6aa61e : proved .noParagraph [(law_A0000002, .para 1 0 3)] = true := by decide +kernel

/-- 國民大會議決總統副總統彈劾案辦法 第 1 條：《中華民國憲法增修條文》第 1 條只有 2 項，沒有第 3 項 -/
theorem f_8e1c11fbd0 : proved .noParagraph [(law_A0000002, .item 1 0 3 3)] = true := by decide +kernel

/-- 中央研究院院士選舉辦法 第 5 條：前項，但前面沒有 -/
theorem f_6ca61fb076 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 各級行政法院法官在職訓練及職前訓練辦法 第 1 條：《行政法院組織法》第 18 條已刪除 -/
theorem f_fd27785ab6 : proved .deletedArticle [(law_A0010055, .art 18 0 false)] = true := by decide +kernel

/-- 提存法施行細則 第 30 條：《提存法施行細則》第 30 條第 1 項只有 4 款，沒有第 5 款 -/
theorem f_f137782989 : proved .noItem [(law_B0010013, .item 30 0 1 5), (law_B0010013, .item 30 0 1 5), (law_B0010013, .item 30 0 2 5), (law_B0010013, .item 30 0 3 5)] = true := by decide +kernel

/-- 少年事件處理法施行細則 第 10 條：《少年事件處理法》第 85-1 條已刪除 -/
theorem f_b3ef992899 : proved .deletedArticle [(law_C0010011, .art 85 1 false)] = true := by decide +kernel

/-- 公職人員選舉罷免法施行細則 第 22 條：《公職人員選舉罷免法施行細則》第 22 條只有 4 款，沒有第 5 款 -/
theorem f_369c4ea358 : proved .noItem [(law_D0020011, .item 22 0 1 5), (law_D0020011, .item 22 0 1 5)] = true := by decide +kernel

/-- 替代役役男撫卹實施辦法 第 3 條：款的編號是 2、3、4、5、6 -/
theorem f_1365e4717c : proved .itemNumbering [(law_D0040025, .itemLabels 3 0 1)] = true := by decide +kernel

/-- 平均地權條例施行細則 第 53 條：《遺產及贈與稅法》第 57 條已刪除 -/
theorem f_4d8f08179c : proved .deletedArticle [(law_G0340072, .art 57 0 false)] = true := by decide +kernel

/-- 農地重劃條例施行細則 第 28 條：款的編號是 1、2、3、4、5、6、7、6、9、10、11 -/
theorem f_d89be162cd : proved .itemNumbering [(law_D0060021, .itemLabels 28 0 1)] = true := by decide +kernel

/-- 金門馬祖東沙南沙地區土地歸還或取得所有權登記審查辦法 第 4 條：《金門馬祖東沙南沙地區安全及輔導條例》已廢止 -/
theorem f_7765cae638 : proved .repealedLaw [(law_F0070011, .para 14 1 2)] = true := by decide +kernel

/-- 國家公園區域內礦業案件處理準則 第 8 條：《礦業法》第 81 條只有 1 項，沒有第 3 項 -/
theorem f_256ad9feb4 : proved .noParagraph [(law_J0020001, .para 81 0 3)] = true := by decide +kernel

/-- 建築技術規則建築設計施工編 第 114 條：《建築技術規則建築設計施工編》第 114 條只有 2 款，沒有第 3 款 -/
theorem f_6c36447a07 : proved .noItem [(law_D0070115, .item 114 0 1 3), (law_D0070115, .item 114 0 1 3)] = true := by decide +kernel

/-- 建築技術規則建築設計施工編 第 115 條：《建築技術規則建築設計施工編》第 115 條只有 3 款，沒有第 9 款 -/
theorem f_71285cce5c : proved .noItem [(law_D0070115, .item 115 0 1 9), (law_D0070115, .item 115 0 1 9)] = true := by decide +kernel

/-- 警察人員互助共濟辦法 第 8 條：《警察人員互助共濟辦法》第 8 條第 1 項只有 4 款，沒有第 5 款 -/
theorem f_f50617163a : proved .noItem [(law_D0080022, .item 8 0 1 5), (law_D0080022, .item 8 0 1 5), (law_D0080022, .item 8 0 2 5)] = true := by decide +kernel

/-- 公共危險物品及可燃性高壓氣體製造儲存處理場所設置標準暨安全管理辦法 第 24 條：《公共危險物品及可燃性高壓氣體製造儲存處理場所設置標準暨安全管理辦法》第 24 條第 1 項只有 5 款，沒有第 9 款 -/
theorem f_d9ae413a70 : proved .noItem [(law_D0120025, .item 24 0 1 9), (law_D0120001, .item 21 0 1 9), (law_D0120025, .item 24 0 1 9), (law_D0120025, .item 24 0 2 9)] = true := by decide +kernel

/-- 各類場所消防安全設備設置標準 第 19 條：《各類場所消防安全設備設置標準》第 19 條第 1 項第 1 款沒有分目，沒有第 1 目 -/
theorem f_f36562a6fe : proved .noSubitem [(law_D0120029, .sub 19 0 1 1 1), (law_D0120001, .sub 12 0 1 1 1)] = true := by decide +kernel

/-- 後備軍人管理規則 第 44 條：前項，但前面沒有 -/
theorem f_fb00589871 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 軍人一次卹金增發基數標準 第 3 條：《軍人撫卹條例》第 18 條沒有分款，沒有第 3 款 -/
theorem f_e0cf3551d6 : proved .noItem [(law_F0050003, .item 18 0 1 3)] = true := by decide +kernel

/-- 國軍退除役官兵輔導條例施行細則 第 11 條：《國軍退除役官兵輔導條例》第 24 條已刪除 -/
theorem f_78257f8b1d : proved .deletedArticle [(law_F0150001, .art 24 0 false)] = true := by decide +kernel

/-- 稅務違章案件減免處罰標準 第 3 條：《土地法》第 30 條已刪除 -/
theorem f_d6ce5059de : proved .deletedArticle [(law_D0060001, .art 30 0 false)] = true := by decide +kernel

/-- 國內營利事業給付外銷佣金辦理扣繳準則 第 1 條：《所得稅法施行細則》第 85 條已刪除 -/
theorem f_0d54f7b9ed : proved .deletedArticle [(law_G0340004, .art 85 0 false)] = true := by decide +kernel

/-- 土地稅法施行細則 第 48 條：《遺產及贈與稅法》第 57 條已刪除 -/
theorem f_af5fc8e6f5 : proved .deletedArticle [(law_G0340072, .art 57 0 false)] = true := by decide +kernel

/-- 定期儲蓄存款質借及中途解約辦法 第 1 條：《銀行法》第 79 條已刪除 -/
theorem f_abc1a3131f : proved .deletedArticle [(law_G0380001, .art 79 0 false)] = true := by decide +kernel

/-- 金融控股公司發起人負責人應具備資格條件負責人兼職限制及應遵行事項準則 第 4 條：《金融控股公司發起人負責人應具備資格條件負責人兼職限制及應遵行事項準則》第 3 條只有 1 項，沒有第 4 項 -/
theorem f_6d017e22f8 : proved .noParagraph [(law_G0380121, .para 3 0 4), (law_G0380121, .para 3 0 4)] = true := by decide +kernel

/-- 保險業辦理國外投資管理辦法 第 13-3 條：《保險業辦理國外投資管理辦法》第 13-3 條只有 1 項，沒有第 4 項 -/
theorem f_a64f21a3d7 : proved .noParagraph [(law_G0390020, .para 13 3 4)] = true := by decide +kernel

/-- 公有山坡地放領辦法 第 7 條：《農業發展條例》第 11 條已刪除 -/
theorem f_a48c613212 : proved .deletedArticle [(law_M0020001, .art 11 0 false)] = true := by decide +kernel

/-- 九二一地震災區國私有土地交換作業辦法 第 2 條：《九二一震災重建暫行條例》已廢止 -/
theorem f_5bd5c5448c : proved .repealedLaw [(law_A0030110, .art 37 0 false)] = true := by decide +kernel

/-- 臺灣省有財產所有權移轉國有及管理機關變更登記作業辦法 第 1 條：《臺灣省政府功能業務與組織調整暫行條例》已廢止 -/
theorem f_9726f884bb : proved .repealedLaw [(law_A0040012, .para 8 0 4)] = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 24 條：《保險公司設立標準》已廢止 -/
theorem f_ebbdf09c32 : proved .repealedLaw [(law_G0390013, .para 11 0 1)] = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 25 條：《保險業管理辦法》已廢止 -/
theorem f_bdc32d1518 : proved .repealedLaw [(law_G0390004, .art 12 0 true)] = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 25 條：《保險公司設立標準》已廢止 -/
theorem f_4e216cd55a : proved .repealedLaw [(law_G0390013, .art 3 0 false)] = true := by decide +kernel

/-- 九二一地震災區歷史建築補助獎勵辦法 第 1 條：《九二一震災重建暫行條例》已廢止 -/
theorem f_3e55924369 : proved .repealedLaw [(law_A0030110, .art 29 1 false)] = true := by decide +kernel

/-- 九二一地震災區公有歷史建築管理維護辦法 第 1 條：《九二一震災重建暫行條例》已廢止 -/
theorem f_d75d8dbdb8 : proved .repealedLaw [(law_A0030110, .art 29 1 false)] = true := by decide +kernel

/-- 行政執行官甄審及訓練辦法 第 3 條：《法務部行政執行署組織條例》已廢止 -/
theorem f_c6cfddfda7 : proved .repealedLaw [(law_I0000016, .art 14 0 false)] = true := by decide +kernel

/-- 律師職前訓練規則 第 1 條：《律師法》第 7 條只有 1 項，沒有第 3 項 -/
theorem f_dd3ba6b2fe : proved .noParagraph [(law_I0020006, .para 7 0 3)] = true := by decide +kernel

/-- 仲裁機構組織與調解程序及費用規則 第 52 條：《民事訴訟費用法》已廢止 -/
theorem f_de7011dc7e : proved .repealedLaw [(law_B0010003, .art 4 0 true)] = true := by decide +kernel

/-- 保安處分累進處遇規程 第 14 條：《中華民國刑法》第 97 條已刪除 -/
theorem f_0381e4a4f6 : proved .deletedArticle [(law_C0000001, .art 97 0 false)] = true := by decide +kernel

/-- 醫院電腦處理個人資料登記管理辦法 第 1 條：《個人資料保護法》第 19 條只有 2 項，沒有第 3 項 -/
theorem f_17651da474 : proved .noParagraph [(law_I0050021, .para 19 0 3)] = true := by decide +kernel

/-- 臺灣省自來水股份有限公司暫行組織規程（新 90.03.14 訂定） 第 1 條：《臺灣省政府功能業務與組織調整暫行條例》已廢止 -/
theorem f_c3f1b4a708 : proved .repealedLaw [(law_A0040012, .art 5 0 false)] = true := by decide +kernel

/-- 用戶用電設備裝置規則 第 248 條：《用戶用電設備裝置規則》第 248 條只有 3 款，沒有第 5 款 -/
theorem f_c59694eba9 : proved .noItem [(law_J0030018, .item 248 0 1 5), (law_J0030018, .item 248 0 1 5)] = true := by decide +kernel

/-- 公營事業移轉民營條例施行細則 第 19 條：《公務人員撫卹法》已廢止 -/
theorem f_01cbbe3aac : proved .repealedLaw [(law_S0090001, .art 9 0 false)] = true := by decide +kernel

/-- 營造業購置自動化設備或技術及防治污染設備或技術適用投資抵減辦法 第 1 條：《促進產業升級條例》已廢止 -/
theorem f_7bb619e452 : proved .repealedLaw [(law_J0040016, .art 6 0 false)] = true := by decide +kernel

/-- 水利法施行細則 第 55-2 條：《水利法施行細則》第 55-2 條只有 1 項，沒有第 2 項 -/
theorem f_644b2f3706 : proved .noParagraph [(law_J0110002, .para 55 2 2)] = true := by decide +kernel

/-- 經濟部所屬事業移轉民營從業人員權益補償辦法 第 2 條：《經濟部所屬事業移轉民營從業人員權益補償辦法》沒有第 12 條 -/
theorem f_0de717ebdb : proved .noArticle [(law_J0120029, .art 12 0 false)] = true := by decide +kernel

/-- 交通部所屬公營事業移轉民營從業人員權益補償辦法 第 2 條：《交通部所屬公營事業移轉民營從業人員權益補償辦法》沒有第 12 條 -/
theorem f_1e08fb19b5 : proved .noArticle [(law_K0020017, .art 12 0 false)] = true := by decide +kernel

/-- 汽車運輸業管理規則 第 90 條：《公路法》沒有第 87 條 -/
theorem f_88864f8019 : proved .noArticle [(law_K0040001, .art 87 0 true)] = true := by decide +kernel

/-- 道路交通安全規則 第 55 條：《道路交通管理處罰條例》第 50 條只有 1 項，沒有第 6 項 -/
theorem f_c01304e261 : proved .noParagraph [(law_K0040012, .item 50 0 6 4), (law_K0040013, .item 50 0 6 4)] = true := by decide +kernel

/-- 電視增力機變頻機及社區共同天線電視設備設立辦法 第 5 條：《電視增力機變頻機及社區共同天線電視設備設立辦法》第 5 條只有 5 項，沒有第 6 項 -/
theorem f_5447fd6166 : proved .noParagraph [(law_K0060016, .para 5 0 6)] = true := by decide +kernel

/-- 電信事業網路互連管理辦法 第 2 條：《平等接取服務管理辦法》已廢止 -/
theorem f_e6afa43bb2 : proved .repealedLaw [(law_K0060065, .art 2 0 false)] = true := by decide +kernel

/-- 船舶設備規則 第 60 條：《船舶設備規則》第 60 條只有 4 款，沒有第 5 款 -/
theorem f_ff3fe72956 : proved .noItem [(law_K0070016, .item 60 0 1 5), (law_K0070016, .item 59 0 1 5), (law_K0070016, .item 59 0 1 5), (law_K0070016, .item 60 0 1 5)] = true := by decide +kernel

/-- 船舶設備規則 第 224 條：《海水污染管理規則》已廢止 -/
theorem f_8e02829252 : proved .repealedLaw [(law_K0080007, .art 23 0 false)] = true := by decide +kernel

/-- 液化氣體船構造與設備規則 第 16 條：《船舶法》第 17 條沒有分款，沒有第 6 款 -/
theorem f_00415d7a2d : proved .noItem [(law_K0070004, .item 17 0 1 6), (law_K0070038, .item 17 0 1 6)] = true := by decide +kernel

/-- 液化氣體船構造與設備規則 第 15 條：目的編號是 1、2、2 -/
theorem f_904e6d4add : proved .itemNumbering [(law_K0070038, .subLabels 15 0 1 1)] = true := by decide +kernel

/-- 大眾捷運系統兩側禁建限建辦法 第 20 條：《大眾捷運系統兩側禁建限建辦法》第 20 條只有 3 項，沒有第 9 項 -/
theorem f_d4f4b38634 : proved .noParagraph [(law_K0120007, .para 20 0 9), (law_K0120001, .para 7 0 9)] = true := by decide +kernel

/-- 罕見疾病醫療照護費用補助辦法 第 6 條：《罕見疾病醫療照護費用補助辦法》第 6 條只有 1 項，沒有第 2 項 -/
theorem f_95445de796 : proved .noParagraph [(law_L0030031, .para 6 0 2)] = true := by decide +kernel

/-- 農業用地興建農舍辦法 第 7 條：《水利法施行細則》第 46 條已刪除 -/
theorem f_28aa2be7cf : proved .deletedArticle [(law_J0110002, .para 46 0 1)] = true := by decide +kernel

/-- 異常氣壓危害預防標準 第 25 條：前項，但前面沒有 -/
theorem f_4a81102f1e : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 高壓氣體勞工安全規則 第 189 條：前條是已刪除的第 188 條 -/
theorem f_b41fcd5c52 : proved .deletedArticle [(law_N0060030, .art 188 0 false)] = true := by decide +kernel

/-- 有線廣播電視審議委員會審議規則 第 3 條：《有線廣播電視法》第 9 條第 1 項沒有分款，沒有第 1 款 -/
theorem f_1f4159b0a0 : proved .noItem [(law_P0050008, .item 9 0 1 1)] = true := by decide +kernel

/-- 香港澳門居民進入臺灣地區及居留定居許可辦法 第 16 條：《就業服務法》第 5 條只有 2 項，沒有第 4 項 -/
theorem f_7407b18ae1 : proved .noParagraph [(law_N0090001, .para 5 0 4)] = true := by decide +kernel

/-- 臺灣地區與大陸地區貿易許可辦法 第 9 條：《臺灣地區與大陸地區貿易許可辦法》第 9 條第 1 項只有 2 款，沒有第 3 款 -/
theorem f_1658073d55 : proved .noItem [(law_Q0040002, .item 9 0 1 3), (law_Q0010001, .item 7 0 1 3), (law_Q0010001, .item 7 0 1 3), (law_Q0040002, .item 9 0 1 3), (law_Q0040002, .item 9 0 2 3), (law_Q0040002, .item 9 0 3 3)] = true := by decide +kernel

/-- 對香港澳門投資或技術合作審核處理辦法 第 10 條：《促進產業升級條例》已廢止 -/
theorem f_415025df36 : proved .repealedLaw [(law_J0040016, .art 10 0 false)] = true := by decide +kernel

/-- 交通事業人員員級晉升高員級資位訓練辦法 第 19 條：《交通事業人員員級晉升高員級資位訓練辦法》第 19 條第 2 項只有 3 款，沒有第 4 款 -/
theorem f_b73fa6cfba : proved .noItem [(law_S0020040, .item 19 0 2 4), (law_S0020009, .item 13 0 1 4), (law_S0020040, .item 19 0 1 4), (law_S0020040, .item 19 0 2 4), (law_S0020040, .item 19 0 3 4)] = true := by decide +kernel

/-- 交通事業人員員級晉升高員級資位訓練辦法 第 19 條：《交通事業人員員級晉升高員級資位訓練辦法》第 19 條第 2 項只有 3 款，沒有第 8 款 -/
theorem f_bf04e3b2df : proved .noItem [(law_S0020040, .item 19 0 2 8), (law_S0020009, .item 13 0 1 8), (law_S0020040, .item 19 0 1 8), (law_S0020040, .item 19 0 2 8), (law_S0020040, .item 19 0 3 8)] = true := by decide +kernel

/-- 警佐警察人員晉升警正官等訓練辦法 第 19 條：《警佐警察人員晉升警正官等訓練辦法》第 19 條第 2 項只有 3 款，沒有第 7 款 -/
theorem f_fe3d2f69b2 : proved .noItem [(law_S0020041, .item 19 0 2 7), (law_S0020005, .item 13 0 1 7), (law_S0020041, .item 19 0 1 7), (law_S0020041, .item 19 0 2 7), (law_S0020041, .item 19 0 3 7)] = true := by decide +kernel

/-- 公務人員考績法施行細則 第 14 條：《公務人員考績法》第 12 條第 1 項沒有分款，沒有第 2 款 -/
theorem f_d35d82bc2a : proved .noItem [(law_S0040001, .item 12 0 1 2)] = true := by decide +kernel

/-- 中華電信股份有限公司從業人員退休撫卹及資遣辦法 第 16 條：《中華電信股份有限公司條例》已廢止 -/
theorem f_6233ee8525 : proved .repealedLaw [(law_K0000053, .art 12 0 false)] = true := by decide +kernel

/-- 專門職業及技術人員普通考試不動產經紀人考試規則 第 6 條：目的編號是 2、3、4、5 -/
theorem f_e40b5d6dab : proved .itemNumbering [(law_R0040050, .subLabels 6 0 1 2)] = true := by decide +kernel

/-- 廢機動車輛回收貯存清除處理方法及設施標準 第 5 條：《廢棄物清理法》第 16 條只有 3 項，沒有第 4 項 -/
theorem f_944a78c924 : proved .noParagraph [(law_O0050001, .para 16 0 4)] = true := by decide +kernel

/-- 輻射防護服務相關業務管理辦法 第 8 條：《輻射防護服務相關業務管理辦法》第 8 條只有 3 款，沒有第 4 款 -/
theorem f_254d8c89db : proved .noItem [(law_J0160020, .item 8 0 1 4), (law_J0160009, .item 3 0 1 4), (law_J0160020, .item 8 0 1 4)] = true := by decide +kernel

/-- 遊艇與動力小船駕駛管理規則 第 33 條：《遊艇與動力小船駕駛管理規則》第 33 條第 3 項只有 3 款，沒有第 5 款 -/
theorem f_37aab1e4fb : proved .noItem [(law_K0070057, .item 33 0 3 5), (law_K0070042, .item 7 0 1 5), (law_K0070057, .item 33 0 1 5), (law_K0070057, .item 33 0 2 5), (law_K0070057, .item 33 0 3 5)] = true := by decide +kernel

/-- 第三審法院為無資力人選任律師為訴訟代理人辦法 第 5 條：《民事訴訟法》第 69 條第 2 項沒有分款，沒有第 2 款 -/
theorem f_e337c74ff6 : proved .noItem [(law_B0010001, .item 69 0 2 2)] = true := by decide +kernel

/-- 外國人從事就業服務法第四十六條第一項第八款至第十款工作資格及審查標準 第 7 條：前條是已刪除的第 6 條 -/
theorem f_8cfddaa40a : proved .deletedArticle [(law_N0090029, .art 6 0 false)] = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 6 條：《政務人員退職酬勞金給與條例施行細則》已廢止 -/
theorem f_273f548710 : proved .repealedLaw [(law_S0080005, .art 14 0 false)] = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 55 條：《政務人員退職撫卹條例施行細則》第 55 條第 1 項第 4 款沒有分目，沒有第 1 目 -/
theorem f_b1571dc902 : proved .noSubitem [(law_S0080020, .sub 55 0 1 4 1), (law_S0080016, .sub 28 0 1 4 1), (law_S0080016, .sub 27 0 1 4 1)] = true := by decide +kernel

/-- 金融交易監視管理辦法 第 1 條：《金融監督管理委員會組織法》沒有第 25 條 -/
theorem f_5aaf8bf858 : proved .noArticle [(law_G0300035, .art 25 0 false)] = true := by decide +kernel

/-- 營利事業投資電影片製作業製作國產電影片投資抵減辦法 第 1 條：《電影法》沒有第 39-1 條 -/
theorem f_d886f5084f : proved .noArticle [(law_P0040002, .para 39 1 4)] = true := by decide +kernel

/-- 營利事業投資電影片製作業製作國產電影片投資抵減辦法 第 5 條：《電影法》沒有第 39-1 條 -/
theorem f_b1beb86247 : proved .noArticle [(law_P0040002, .para 39 1 1)] = true := by decide +kernel

/-- 證券投資信託基金管理辦法（93.10.30 訂定） 第 55 條：《證券投資信託基金管理辦法（93.10.30 訂定）》第 55 條只有 2 項，沒有第 5 項 -/
theorem f_c7fa7cdfb1 : proved .noParagraph [(law_G0400082, .para 55 0 5), (law_G0400121, .para 1 0 5), (law_G0400121, .para 7 0 5), (law_G0400121, .para 9 0 5)] = true := by decide +kernel

/-- 全國農業金庫執照費收費標準 第 1 條：《銀行法》第 60 條已刪除 -/
theorem f_b344f4d667 : proved .deletedArticle [(law_G0380001, .art 60 0 false)] = true := by decide +kernel

/-- 專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則 第 6 條：《專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則》第 6 條第 1 項沒有分款，沒有第 1 款 -/
theorem f_8979de04ab : proved .noItem [(law_R0040065, .item 6 0 1 1), (law_R0040065, .item 6 0 1 1), (law_R0040065, .item 6 0 2 1), (law_R0040065, .item 6 0 3 1)] = true := by decide +kernel

/-- 專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則 第 6 條：《專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則》第 6 條第 1 項沒有分款，沒有第 3 款 -/
theorem f_6056ba0730 : proved .noItem [(law_R0040065, .item 6 0 1 3), (law_R0040065, .item 6 0 1 3), (law_R0040065, .item 6 0 2 3), (law_R0040065, .item 6 0 3 3)] = true := by decide +kernel

/-- 證券交易法第一百五十七條之一第五項及第六項重大消息範圍及其公開方式管理辦法 第 3 條：《會計師查核簽證財務報表規則（90.12.19訂定）》沒有第 2-1 條 -/
theorem f_d290d14468 : proved .noArticle [(law_J0080023, .art 2 1 false)] = true := by decide +kernel

/-- 所得基本稅額條例施行細則 第 10 條：《所得基本稅額條例施行細則》第 10 條第 2 項只有 3 款，沒有第 9 款 -/
theorem f_965e7f19dd : proved .noItem [(law_G0340116, .item 10 0 2 9), (law_G0340116, .item 10 0 1 9), (law_G0340116, .item 10 0 2 9)] = true := by decide +kernel

/-- 資源回收再利用事業購置設備及研究支出適用投資抵減辦法 第 13 條：《促進產業升級條例》已廢止 -/
theorem f_d8e681076b : proved .repealedLaw [(law_J0040016, .art 6 0 false)] = true := by decide +kernel

/-- 證券商辦理客戶委託保管及運用其款項管理辦法 第 9 條：《證券商辦理客戶委託保管及運用其款項管理辦法》第 9 條第 1 項第 5 款沒有分目，沒有第 5 目 -/
theorem f_0e658cd7d5 : proved .noSubitem [(law_G0400140, .sub 9 0 1 5 5), (law_G0400001, .sub 6 0 1 5 5)] = true := by decide +kernel

/-- 警正警察人員晉升警監官等訓練辦法 第 19 條：《警正警察人員晉升警監官等訓練辦法》第 19 條第 2 項只有 3 款，沒有第 6 款 -/
theorem f_1f89269631 : proved .noItem [(law_S0020056, .item 19 0 2 6), (law_S0020005, .item 13 0 1 6), (law_S0020056, .item 19 0 1 6), (law_S0020056, .item 19 0 2 6), (law_S0020056, .item 19 0 3 6)] = true := by decide +kernel

/-- 未產生經濟效益之非都市土地墳墓用地認定標準 第 2 條：《區域計畫法施行細則》第 15 條第 1 項只有 6 款，沒有第 17 款 -/
theorem f_5d4f461407 : proved .noItem [(law_D0070031, .item 15 0 1 17)] = true := by decide +kernel

/-- 臺灣地區與大陸地區海運直航許可管理辦法 第 5 條：《航業法》沒有第 62 條 -/
theorem f_28a25b5c01 : proved .noArticle [(law_K0070001, .art 62 0 false)] = true := by decide +kernel

/-- 法官助理遴用訓練業務管理及考核辦法 第 7 條：前項，但前面沒有 -/
theorem f_371f52b746 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_471e810b4d : proved .repealedLaw [(law_A0030237, .art 20 0 false)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_197cce2b3a : proved .repealedLaw [(law_A0030237, .art 20 0 false)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_95f6fe49d8 : proved .repealedLaw [(law_A0030237, .art 20 0 false)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 3 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_143f3801ee : proved .repealedLaw [(law_A0030237, .art 20 0 false)] = true := by decide +kernel

/-- 金融機構承受災區放款擔保品全部毀損或滅失補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_292095c963 : proved .repealedLaw [(law_A0030237, .art 18 0 false)] = true := by decide +kernel

/-- 金融機構承受災區放款擔保品全部毀損或滅失補助辦法 第 6 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_fd62aa3786 : proved .repealedLaw [(law_A0030237, .art 7 0 false)] = true := by decide +kernel

/-- 銀行法第三十三條之三授權規定事項辦法 第 2 條：前項，但前面沒有 -/
theorem f_c80f50ad85 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 再生能源發電設備設置管理辦法 第 16 條：《再生能源發電設備設置管理辦法》第 16 條第 3 項只有 2 款，沒有第 5 款 -/
theorem f_83877bfa9d : proved .noItem [(law_J0130041, .item 16 0 3 5), (law_J0130041, .item 16 0 1 5), (law_J0130041, .item 16 0 2 5), (law_J0130041, .item 16 0 3 5), (law_J0130041, .item 16 0 4 5), (law_J0130041, .item 16 0 5 5), (law_J0130041, .item 16 0 6 5)] = true := by decide +kernel

/-- 興辦工業人使用毗連非都市土地擴展計畫申請審查辦法 第 6 條：《水利法施行細則》第 46 條已刪除 -/
theorem f_5b38bd7408 : proved .deletedArticle [(law_J0110002, .art 46 0 false)] = true := by decide +kernel

/-- 公司或有限合夥事業研究發展支出適用投資抵減辦法 第 7 條：《公司或有限合夥事業研究發展支出適用投資抵減辦法》第 7 條只有 1 項，沒有第 3 項 -/
theorem f_07a5262e8e : proved .noParagraph [(law_J0030113, .para 7 0 3), (law_J0040051, .para 8 0 3)] = true := by decide +kernel

/-- 人體生物資料庫審查費收費標準 第 1 條：《人體生物資料庫審查費收費標準》沒有第 10 條 -/
theorem f_66648e99a0 : proved .noArticle [(law_L0020174, .para 10 0 1)] = true := by decide +kernel

/-- 行政院功能業務與組織調整暫行條例施行期間各機關依組織法規聘任人員權益保障處理辦法 第 4 條：《學校教職員退休條例》已廢止 -/
theorem f_41a05cdb4c : proved .repealedLaw [(law_H0150004, .art 3 0 false)] = true := by decide +kernel

/-- 未產生經濟效益之嚴重地層下陷區之農牧用地及養殖用地認定標準 第 2 條：《區域計畫法施行細則》第 15 條第 1 項只有 6 款，沒有第 7 款 -/
theorem f_227d20df25 : proved .noItem [(law_D0070031, .item 15 0 1 7)] = true := by decide +kernel

/-- 家事事件審理細則 第 157 條：《精神衛生法》第 42 條只有 2 項，沒有第 3 項 -/
theorem f_669ba085a8 : proved .noParagraph [(law_L0020030, .para 42 0 3)] = true := by decide +kernel

/-- 司法院法官遴選委員會法官代表票選辦法 第 7 條：《司法院法官遴選委員會法官代表票選辦法》第 7 條第 1 項只有 6 款，沒有第 7 款 -/
theorem f_5d1a2af077 : proved .noItem [(law_A0030253, .item 7 0 1 7), (law_A0030253, .item 7 0 1 7), (law_A0030253, .item 7 0 2 7)] = true := by decide +kernel

/-- 消防機具器材及設備登錄機構規費收費標準 第 2 條：《消防機具器材及設備登錄機構規費收費標準》沒有第 7 條 -/
theorem f_ffc9c94705 : proved .noArticle [(law_D0120052, .art 7 0 false)] = true := by decide +kernel

/-- 國立臺灣圖書館處務規程 第 9 條：款的編號是 1、2、3、3、4、5 -/
theorem f_c8a271127c : proved .itemNumbering [(law_H0010050, .itemLabels 9 0 1)] = true := by decide +kernel

/-- 管制藥品證照與輸入輸出及製造同意書審查費收費標準 第 1 條：《管制藥品管理條例》第 42-1 條已刪除 -/
theorem f_353bba892f : proved .deletedArticle [(law_L0030010, .art 42 1 false)] = true := by decide +kernel

/-- 專科以上學校兼任教師聘任辦法 第 8 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_516e2550d6 : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 專科以上學校兼任教師聘任辦法 第 8 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_83f9341d97 : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 專科以上學校兼任教師聘任辦法 第 8 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_ae21d64d16_2 : proved .noArticle [(law_H0080067, .para 27 1 4)] = true := by decide +kernel

/-- 專營電子支付機構專用存款帳戶管理辦法 第 20 條：前項，但前面沒有 -/
theorem f_ade81b952d : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 緩起訴處分金與認罪協商金補助款收支運用及監督管理辦法 第 4 條：《刑事訴訟法》第 29 條只有 1 項，沒有第 3 項 -/
theorem f_dc86476634 : proved .noParagraph [(law_C0010001, .item 29 0 3 3), (law_I0030046, .item 29 0 3 3)] = true := by decide +kernel

/-- 藥品回收處理辦法 第 3 條：《藥事法》第 80 條第 1 項只有 6 款，沒有第 7 款 -/
theorem f_33c8cb1201 : proved .noItem [(law_L0030001, .item 80 0 1 7)] = true := by decide +kernel

/-- 藥品回收處理辦法 第 10 條：《藥事法》第 80 條第 1 項只有 6 款，沒有第 7 款 -/
theorem f_cb26c8a648 : proved .noItem [(law_L0030001, .item 80 0 1 7)] = true := by decide +kernel

/-- 專科以上學校遴聘業界專家協同教學實施辦法 第 6 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_508b2a0455 : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 專科以上學校遴聘業界專家協同教學實施辦法 第 6 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_311a45868e : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 專科以上學校遴聘業界專家協同教學實施辦法 第 6 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_8fd1113265_2 : proved .noArticle [(law_H0080067, .para 27 1 4)] = true := by decide +kernel

/-- 高級中等學校遴聘業界專家協同教學實施辦法 第 7 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_4e8570ebe2 : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 高級中等學校遴聘業界專家協同教學實施辦法 第 7 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_5d2b69aabd : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 高級中等學校遴聘業界專家協同教學實施辦法 第 7 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_7f6f3f70cc : proved .noArticle [(law_H0080067, .para 27 1 4)] = true := by decide +kernel

/-- 購買新小型汽機車及中古汽機車報廢或出口換購新車減徵退還新車貨物稅辦法 第 2 條：《購買新小型汽機車及中古汽機車報廢或出口換購新車減徵退還新車貨物稅辦法》第 2 條只有 2 項，沒有第 4 項 -/
theorem f_0731974905 : proved .noParagraph [(law_G0340140, .para 2 0 4)] = true := by decide +kernel

/-- 廣播事業設立許可辦法 第 3 條：《無線廣播電視電臺設置使用管理辦法（109.11.24 訂定）》沒有第 26 條 -/
theorem f_00f388a165 : proved .noArticle [(law_K0060153, .art 26 0 false)] = true := by decide +kernel

/-- 餐館業事業廢棄物再利用管理辦法 第 4 條：《餐館業事業廢棄物再利用管理辦法》第 3 條只有 4 項，沒有第 5 項 -/
theorem f_a48f7ef37d : proved .noParagraph [(law_L0040136, .para 3 0 5), (law_L0040136, .para 3 0 5)] = true := by decide +kernel

/-- 學校辦理藝術家及專業藝術團體駐校實施辦法 第 11 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_54a0005bfc : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 學校辦理藝術家及專業藝術團體駐校實施辦法 第 11 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_62fd4a2902 : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 學校辦理藝術家及專業藝術團體駐校實施辦法 第 11 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_9ec83d7f1a : proved .noArticle [(law_H0080067, .para 27 1 4)] = true := by decide +kernel

/-- 長期照顧服務機構設立許可及管理辦法 第 7 條：《長期照顧服務機構設立許可及管理辦法》第 6-1 條只有 1 項，沒有第 2 項 -/
theorem f_5413939e77 : proved .noParagraph [(law_L0070044, .item 6 1 2 1), (law_L0070044, .item 6 1 1 1), (law_L0070044, .item 6 1 1 1)] = true := by decide +kernel

/-- 資恐防制審議會之運作與制裁例外措施及其限制事項辦法 第 3 條：《資恐防制法》第 6 條第 1 項只有 3 款，沒有第 4 款 -/
theorem f_1cba227766 : proved .noItem [(law_I0030047, .item 6 0 1 4)] = true := by decide +kernel

/-- 就業金卡與就業 PASS 卡及創業家簽證規費收費標準 第 4 條：《就業金卡與就業 PASS 卡及創業家簽證規費收費標準》第 4 條第 3 項只有 2 款，沒有第 3 款 -/
theorem f_4f69bffa9e : proved .noItem [(law_D0080205, .sub 4 0 3 3 1)] = true := by decide +kernel

/-- 金融科技創新實驗審查會議及評估會議運作辦法 第 6 條：《金融科技創新實驗審查會議及評估會議運作辦法》沒有第 16 條 -/
theorem f_1bce233b90 : proved .noArticle [(law_G0380258, .art 16 0 false)] = true := by decide +kernel

/-- 特定體育團體建立運動教練資格檢定及管理辦法 第 4 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_9e8f11de94 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 特定體育團體建立運動教練資格檢定及管理辦法 第 4-1 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_c7d68d5244 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 特定體育團體建立運動教練資格檢定及管理辦法 第 13 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_2989a42375 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 辦理融資性租賃業務事業防制洗錢辦法 第 4 條：《資恐防制法》第 6 條第 1 項只有 3 款，沒有第 4 款 -/
theorem f_3020ab5890 : proved .noItem [(law_I0030047, .item 6 0 1 4)] = true := by decide +kernel

/-- 偏遠地區學校專案聘任教師甄選聘任辦法 第 14-3 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_abc8ed852b : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 偏遠地區學校專案聘任教師甄選聘任辦法 第 14-3 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_8d08d0c22d : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 偏遠地區學校專案聘任教師甄選聘任辦法 第 14-3 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_c85044fd22_2 : proved .noArticle [(law_H0080067, .para 27 1 4)] = true := by decide +kernel

/-- 金融監督管理委員會所管特定非公務機關資通安全管理作業辦法 第 1 條：《資通安全管理法》第 16 條只有 3 項，沒有第 6 項 -/
theorem f_e68c23b718 : proved .noParagraph [(law_A0030297, .para 16 0 6)] = true := by decide +kernel

/-- 衛生福利部所管特定非公務機關資通安全管理作業辦法 第 1 條：《資通安全管理法》第 16 條只有 3 項，沒有第 6 項 -/
theorem f_d0dcc59a2b : proved .noParagraph [(law_A0030297, .para 16 0 6)] = true := by decide +kernel

/-- 境外資金匯回管理運用及課稅作業辦法 第 3 條：《所得基本稅額條例》第 12 條第 1 項只有 5 款，沒有第 6 款 -/
theorem f_48fadbb540 : proved .noItem [(law_G0340115, .item 12 0 1 6)] = true := by decide +kernel

/-- 無人載具科技創新實驗計畫牌照核發辦法 第 10 條：《無人載具科技創新實驗條例》第 5 條第 1 項沒有分款，沒有第 19 款 -/
theorem f_f06269cc7f : proved .noItem [(law_J0030147, .item 5 0 1 19)] = true := by decide +kernel

/-- 經濟部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_18489f1a44 : proved .repealedLaw [(law_L0050039, .para 9 0 3)] = true := by decide +kernel

/-- 行政院農業委員會對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_a0a6d23df4 : proved .repealedLaw [(law_L0050039, .para 9 0 3)] = true := by decide +kernel

/-- 客家委員會對受嚴重特殊傳染性肺炎影響發生營運困難產業振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_1c51be8336 : proved .repealedLaw [(law_L0050039, .para 9 0 3)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_bd4b55148b : proved .repealedLaw [(law_L0050039, .para 9 0 3)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 23 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_244afcc59b : proved .repealedLaw [(law_L0050039, .para 9 0 1)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 25-3 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_c9a4e70b46 : proved .repealedLaw [(law_L0050039, .para 9 0 1)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 29-1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_df3b68aecb : proved .repealedLaw [(law_L0050039, .para 9 0 1)] = true := by decide +kernel

/-- 特定工廠登記辦法 第 18 條：《特定工廠登記辦法》第 18 條只有 6 項，沒有第 27 項 -/
theorem f_235564d060 : proved .noParagraph [(law_J0030152, .para 18 0 27)] = true := by decide +kernel

/-- 教育部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_5a3ac0ddac : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 財政部對受嚴重特殊傳染性肺炎影響發生營運困難公益彩券經銷商紓困辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_5753a30638 : proved .repealedLaw [(law_L0050039, .para 9 0 3)] = true := by decide +kernel

/-- 律師資格審查會審議規則 第 8 條：《律師法》第 9 條第 3 項沒有分款，沒有第 2 款 -/
theorem f_a861718e90 : proved .noItem [(law_I0020006, .item 9 0 3 2)] = true := by decide +kernel

/-- 憲法訴訟卷宗保管歸檔及保存辦法 第 11 條：《中華民國憲法》第 7 條沒有分款，沒有第 1 款 -/
theorem f_50c91157ad : proved .noItem [(law_A0000001, .item 7 0 1 1), (law_A0030159, .item 7 0 1 1), (law_A0020200, .item 7 0 1 1)] = true := by decide +kernel

/-- 外國專業人才及其配偶子女申請永久居留無不良素行認定標準 第 1 條：《外國專業人才延攬及僱用法》第 14 條只有 1 項，沒有第 6 項 -/
theorem f_332e49608c : proved .noParagraph [(law_A0030295, .para 14 0 6)] = true := by decide +kernel

/-- 數位發展部協助產業創新活動補助獎勵及輔導辦法 第 5 條：《數位發展部協助產業創新活動補助獎勵及輔導辦法》第 5 條只有 3 款，沒有第 9 款 -/
theorem f_750f687550 : proved .noItem [(law_J0030155, .item 5 0 1 9), (law_J0040051, .item 3 0 1 9), (law_J0030155, .item 5 0 1 9)] = true := by decide +kernel

/-- 數位發展部協助產業創新活動補助獎勵及輔導辦法 第 5 條：《數位發展部協助產業創新活動補助獎勵及輔導辦法》第 5 條只有 3 款，沒有第 8 款 -/
theorem f_bda339d3b1 : proved .noItem [(law_J0030155, .item 5 0 1 8), (law_J0040051, .item 3 0 1 8), (law_J0030155, .item 5 0 1 8)] = true := by decide +kernel

/-- 教保相關人員違法事件調查處理辦法 第 20 條：《教保相關人員違法事件調查處理辦法》第 20 條只有 6 款，沒有第 10 款 -/
theorem f_ef8692f17d : proved .noItem [(law_H0070087, .item 20 0 1 10), (law_H0070087, .item 20 0 1 10)] = true := by decide +kernel

/-- 文化部執行疫後振興藝文產業及藝文消費措施辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_eb0d0a31a7 : proved .repealedLaw [(law_A0030343, .para 4 0 1)] = true := by decide +kernel

/-- 經濟部推動產業及中小企業升級轉型辦法 第 3 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_3e3b3901ef : proved .repealedLaw [(law_A0030343, .art 3 0 false)] = true := by decide +kernel

/-- 衛生福利部關懷弱勢加發生活補助及擴大實（食）物銀行補助辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_b8be857cea : proved .repealedLaw [(law_A0030343, .art 4 0 false)] = true := by decide +kernel

/-- 交通部加速擴大吸引國際觀光客獎勵補助辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_69fde14c3e : proved .repealedLaw [(law_A0030343, .art 4 0 false)] = true := by decide +kernel

/-- 農業部執行疫後強化農業韌性及農漁民協助措施辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_180049d4b3 : proved .repealedLaw [(law_A0030343, .art 4 0 false)] = true := by decide +kernel

/-- 內政部對中產以下自用住宅貸款戶支持辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_40d84bc127 : proved .repealedLaw [(law_A0030343, .art 4 0 false)] = true := by decide +kernel

/-- 內政部國家公園署太魯閣國家公園管理處辦事細則 第 4 條：《內政部國家公園署太魯閣國家公園管理處辦事細則》第 4 條第 1 項只有 7 款，沒有第 9 款 -/
theorem f_c81762227c : proved .noItem [(law_D0010135, .item 4 0 1 9), (law_D0010135, .item 4 0 1 9), (law_D0010135, .item 4 0 2 9)] = true := by decide +kernel

/-- 再生醫療技術及指定製劑管理辦法 第 4 條：《再生醫療技術及指定製劑管理辦法》第 4 條只有 2 項，沒有第 6 項 -/
theorem f_4039929a4f : proved .noParagraph [(law_L0020250, .para 4 0 6)] = true := by decide +kernel

/-- 外國技術人力工作資格及許可管理辦法 第 8 條：《外國技術人力工作資格及許可管理辦法》第 8 條第 2 項只有 2 款，沒有第 10 款 -/
theorem f_17cf03a7cc : proved .noItem [(law_N0090064, .item 8 0 2 10), (law_N0090064, .item 8 0 1 10), (law_N0090064, .item 8 0 2 10)] = true := by decide +kernel

/-- 都市更新條例 第 3 條：「更新單元」的定義用到「都市更新事業」，「都市更新事業」的定義又用到「更新單元」 -/
theorem c_2f24f40b95 : circular (law_D0070008.defs [(3, 0)]) zh!"更新單元" zh!"都市更新事業" = true := by decide +kernel

/-- 犯罪被害人權益保障法 第 3 條：「犯罪行為」的定義用到「犯罪被害人」，「犯罪被害人」的定義又用到「犯罪行為」 -/
theorem c_6876dee394 : circular (law_I0050005.defs [(3, 0)]) zh!"犯罪行為" zh!"犯罪被害人" = true := by decide +kernel

/-- 公路法 第 2 條：「公路」的定義用到「國道」，「國道」的定義又用到「公路」 -/
theorem c_f9c7daa54f : circular (law_K0040001.defs [(2, 0)]) zh!"公路" zh!"國道" = true := by decide +kernel

/-- 船舶法 第 3 條：「船舶」的定義用到「遊艇」，「遊艇」的定義又用到「船舶」 -/
theorem c_c5e67f1f34 : circular (law_K0070004.defs [(3, 0)]) zh!"船舶" zh!"遊艇" = true := by decide +kernel

/-- 船舶法 第 3 條：「乘客」的定義用到「特種人員」，「特種人員」的定義又用到「乘客」 -/
theorem c_ec860c1533 : circular (law_K0070004.defs [(3, 0)]) zh!"乘客" zh!"特種人員" = true := by decide +kernel

/-- 動物保護法 第 3 條：「動物」的定義用到「寵物」，「寵物」的定義又用到「動物」 -/
theorem c_4ddb8ea550 : circular (law_M0060027.defs [(3, 0)]) zh!"動物" zh!"寵物" = true := by decide +kernel

/-- 勞動基準法 第 2 條：「派遣勞工」的定義用到「要派單位」，「要派單位」的定義又用到「派遣勞工」 -/
theorem c_4938d28b24 : circular (law_N0030001.defs [(2, 0)]) zh!"派遣勞工" zh!"要派單位" = true := by decide +kernel

/-- 資源循環推動法 第 3 條：「再生利用」的定義用到「再生資源」，「再生資源」的定義又用到「再生利用」 -/
theorem c_c9e422c28e : circular (law_O0050049.defs [(3, 0)]) zh!"再生利用" zh!"再生資源" = true := by decide +kernel

/-- 金融資產證券化條例 第 4 條：「創始機構」的定義用到「資產」，「資產」的定義又用到「創始機構」 -/
theorem c_9c3c86fc43 : circular (law_G0380122.defs [(4, 0)]) zh!"創始機構" zh!"資產" = true := by decide +kernel

/-- 放射性物料管理法 第 4 條：「放射性廢棄物」的定義用到「最終處置」，「最終處置」的定義又用到「放射性廢棄物」 -/
theorem c_95f3942b19 : circular (law_J0160015.defs [(4, 0)]) zh!"放射性廢棄物" zh!"最終處置" = true := by decide +kernel

/-- 不動產證券化條例 第 4 條：「不動產投資信託基金」的定義用到「受益證券」，「受益證券」的定義又用到「不動產投資信託基金」 -/
theorem c_84e9ad6558 : circular (law_G0380169.defs [(4, 0)]) zh!"不動產投資信託基金" zh!"受益證券" = true := by decide +kernel

/-- 低放射性廢棄物最終處置設施場址設置條例 第 3 條：「放射性廢棄物」的定義用到「最終處置」，「最終處置」的定義又用到「放射性廢棄物」 -/
theorem c_4e89d2b04e : circular (law_J0160079.defs [(3, 0)]) zh!"放射性廢棄物" zh!"最終處置" = true := by decide +kernel

/-- 人體生物資料庫管理條例 第 3 條：「參與者」的定義用到「生物檢體」，「生物檢體」的定義又用到「參與者」 -/
theorem c_6982fd8fc1 : circular (law_L0020164.defs [(3, 0)]) zh!"參與者" zh!"生物檢體" = true := by decide +kernel

/-- 高級中等學校建教合作實施及建教生權益保障法 第 3 條：「建教合作契約」的定義用到「建教合作機構」，「建教合作機構」的定義又用到「建教合作契約」 -/
theorem c_fe45f832f1 : circular (law_H0060042.defs [(3, 0)]) zh!"建教合作契約" zh!"建教合作機構" = true := by decide +kernel

/-- 高級中等以下學校學生及教保服務機構幼兒團體保險條例 第 4 條：「幼兒」的定義用到「教保服務機構」，「教保服務機構」的定義又用到「幼兒」 -/
theorem c_19c4527646 : circular (law_H0070078.defs [(4, 0)]) zh!"幼兒" zh!"教保服務機構" = true := by decide +kernel

/-- 醫療事故預防及爭議處理法 第 3 條：「當事人」的定義用到「醫療爭議」，「醫療爭議」的定義又用到「當事人」 -/
theorem c_fa8f8e7280 : circular (law_L0020227.defs [(3, 0)]) zh!"當事人" zh!"醫療爭議" = true := by decide +kernel

/-- 外送員權益保障及外送平臺管理法 第 3 條：「報酬」的定義用到「外送服務契約」，「外送服務契約」的定義又用到「報酬」 -/
theorem c_b5fb4d22bc : circular (law_N0020024.defs [(3, 0)]) zh!"報酬" zh!"外送服務契約" = true := by decide +kernel

/-- 在中華民國專屬經濟海域或大陸礁層建造使用改變拆除人工島嶼設施或結構許可辦法 第 3 條：「人工島嶼」的定義用到「使用」，「使用」的定義又用到「人工島嶼」 -/
theorem c_36e07f64b2 : circular (law_A0030122.defs [(3, 0)]) zh!"人工島嶼" zh!"使用" = true := by decide +kernel

/-- 建築物昇降設備設置及檢查管理辦法 第 2 條：「專業廠商」的定義用到「專業技術人員」，「專業技術人員」的定義又用到「專業廠商」 -/
theorem c_50744c8965 : circular (law_D0070147.defs [(2, 0)]) zh!"專業廠商" zh!"專業技術人員" = true := by decide +kernel

/-- 關務人員職期調任互調或輪調辦法 第 2 條：「調動」的定義用到「輪調」，「輪調」的定義又用到「調動」 -/
theorem c_a00866136f : circular (law_G0350040.defs [(2, 0)]) zh!"調動" zh!"輪調" = true := by decide +kernel

/-- 特殊教育學校設立變更停辦合併及人員編制標準 第 2 條：「改名」的定義用到「變更」，「變更」的定義又用到「改名」 -/
theorem c_2b34782585 : circular (law_H0080034.defs [(2, 0)]) zh!"改名" zh!"變更" = true := by decide +kernel

/-- 輸配電設備裝置規則 第 7 條：「被有效接地」的定義用到「電壓」，「電壓」的定義又用到「被有效接地」 -/
theorem c_2d6b61b1a7 : circular (law_J0030019.defs [(7, 0)]) zh!"被有效接地" zh!"電壓" = true := by decide +kernel

/-- 河川管理辦法 第 6 條：「河口區」的定義用到「河川區域」，「河川區域」的定義又用到「河口區」 -/
theorem c_5cb71d5a9c : circular (law_J0110029.defs [(6, 0)]) zh!"河口區" zh!"河川區域" = true := by decide +kernel

/-- 電信管制射頻器材審驗辦法 第 2 條：「射頻模組（組件）」的定義用到「平臺」，「平臺」的定義又用到「射頻模組（組件）」 -/
theorem c_765ce430f0 : circular (law_K0060036.defs [(2, 0)]) zh!"射頻模組（組件）" zh!"平臺" = true := by decide +kernel

/-- 化學液體船構造與設備規則 第 2 條：「泵室」的定義用到「貨物區域」，「貨物區域」的定義又用到「泵室」 -/
theorem c_1d8d70aacd : circular (law_K0070036.defs [(2, 0)]) zh!"泵室" zh!"貨物區域" = true := by decide +kernel

/-- 液化氣體船構造與設備規則 第 3 條：「主屏壁」的定義用到「貨物圍護系統」，「貨物圍護系統」的定義又用到「主屏壁」 -/
theorem c_091757d0e0 : circular (law_K0070038.defs [(3, 0)]) zh!"主屏壁" zh!"貨物圍護系統" = true := by decide +kernel

/-- 航空產品與其各項裝備及零組件適航維修管理規則 第 2 條：「年限狀態」的定義用到「年限管制件」，「年限管制件」的定義又用到「年限狀態」 -/
theorem c_c1da7de5bd : circular (law_K0090010.defs [(2, 0)]) zh!"年限狀態" zh!"年限管制件" = true := by decide +kernel

/-- 漁船船員管理規則 第 2 條：「幹部船員」的定義用到「輪機長」，「輪機長」的定義又用到「幹部船員」 -/
theorem c_1d9bd7cbcc : circular (law_M0050006.defs [(2, 0)]) zh!"幹部船員" zh!"輪機長" = true := by decide +kernel

/-- 聚氨基甲酸酯塗布業揮發性有機物空氣污染管制及排放標準 第 2 條：「密閉排氣系統」的定義用到「污染防制設備」，「污染防制設備」的定義又用到「密閉排氣系統」 -/
theorem c_c6048bc541 : circular (law_O0020071.defs [(2, 0)]) zh!"密閉排氣系統" zh!"污染防制設備" = true := by decide +kernel

/-- 公務人員加給給與辦法 第 3 條：「機關」的定義用到「組織法規」，「組織法規」的定義又用到「機關」 -/
theorem c_44b19b21a8 : circular (law_S0030007.defs [(3, 0)]) zh!"機關" zh!"組織法規" = true := by decide +kernel

/-- 廢乾電池回收貯存清除處理方法及設施標準 第 2 條：「回收」的定義用到「廢乾電池」，「廢乾電池」的定義又用到「回收」 -/
theorem c_9b11023f5d : circular (law_O0050059.defs [(2, 0)]) zh!"回收" zh!"廢乾電池" = true := by decide +kernel

/-- 自來水水質標準 第 2 條：「大腸桿菌群」的定義用到「膜濾法」，「膜濾法」的定義又用到「大腸桿菌群」 -/
theorem c_a4844e9212 : circular (law_J0110037.defs [(2, 0)]) zh!"大腸桿菌群" zh!"膜濾法" = true := by decide +kernel

/-- 存款帳戶及其疑似不法或顯屬異常交易管理辦法 第 3 條：「警示帳戶」的定義用到「通報」，「通報」的定義又用到「警示帳戶」 -/
theorem c_1c15a50722 : circular (law_G0380199.defs [(3, 0)]) zh!"警示帳戶" zh!"通報" = true := by decide +kernel

/-- 蒙特婁議定書列管化學物質管理辦法 第 2 條：「再精製」的定義用到「列管化學物質」，「列管化學物質」的定義又用到「再精製」 -/
theorem c_3d0554aacb : circular (law_O0020074.defs [(2, 0)]) zh!"再精製" zh!"列管化學物質" = true := by decide +kernel

/-- 基因轉殖水產動植物田間試驗管理規則 第 2 條：「受體水產動植物」的定義用到「基因轉殖」，「基因轉殖」的定義又用到「受體水產動植物」 -/
theorem c_8465aaf608 : circular (law_M0050039.defs [(2, 0)]) zh!"受體水產動植物" zh!"基因轉殖" = true := by decide +kernel

/-- 工業專用港或工業專用碼頭規劃興建經營管理辦法 第 3 條：「公民營事業」的定義用到「工業專用港」，「工業專用港」的定義又用到「公民營事業」 -/
theorem c_dcc3d82d39 : circular (law_J0030104.defs [(3, 0)]) zh!"公民營事業" zh!"工業專用港" = true := by decide +kernel

/-- 動物保護講習辦法 第 2 條：「講授」的定義用到「講習」，「講習」的定義又用到「講授」 -/
theorem c_2fec2fb41c : circular (law_M0060086.defs [(2, 0)]) zh!"講授" zh!"講習" = true := by decide +kernel

/-- 租稅協定稅務用途資訊交換作業辦法 第 3 條：「租稅協定」的定義用到「締約他方」，「締約他方」的定義又用到「租稅協定」 -/
theorem c_c37a937d02 : circular (law_G0340148.defs [(3, 0)]) zh!"租稅協定" zh!"締約他方" = true := by decide +kernel

/-- 購買電冰箱冷暖氣機除濕機退還減徵貨物稅稅額辦法 第 2 條：「符合本條文規定之電器類貨物」的定義用到「購買日」，「購買日」的定義又用到「符合本條文規定之電器類貨物」 -/
theorem c_9e3bdb72bf : circular (law_G0340153.defs [(2, 0)]) zh!"符合本條文規定之電器類貨物" zh!"購買日" = true := by decide +kernel

/-- 電信號碼申請及核配辦法 第 2 條：「識別碼」的定義用到「電信號碼」，「電信號碼」的定義又用到「識別碼」 -/
theorem c_ffd768765f : circular (law_K0060119.defs [(2, 0)]) zh!"識別碼" zh!"電信號碼" = true := by decide +kernel

/-- 電信管制射頻器材審驗管理辦法 第 2 條：「平臺」的定義用到「非隨插即用射頻模組（組件）」，「非隨插即用射頻模組（組件）」的定義又用到「平臺」 -/
theorem c_6a2aaa4580 : circular (law_K0060137.defs [(2, 0)]) zh!"平臺" zh!"非隨插即用射頻模組（組件）" = true := by decide +kernel

/-- 輸入醫療器材邊境抽查檢驗辦法 第 2 條：「查核」的定義用到「查驗」，「查驗」的定義又用到「查核」 -/
theorem c_4e65cf01aa : circular (law_L0030122.defs [(2, 0)]) zh!"查核" zh!"查驗" = true := by decide +kernel

/-- 老舊車輛汰舊換新空氣污染物減量補助辦法 第 2 條：「六期柴油大客貨車」的定義用到「新車」，「新車」的定義又用到「六期柴油大客貨車」 -/
theorem c_2bb3a4341a : circular (law_O0020134.defs [(2, 0)]) zh!"六期柴油大客貨車" zh!"新車" = true := by decide +kernel

/-- 溫室氣體減量額度交易拍賣及移轉管理辦法 第 2 條：「移轉」的定義用到「額度帳戶」，「額度帳戶」的定義又用到「移轉」 -/
theorem c_0b8d879b1a : circular (law_O0020138.defs [(2, 0)]) zh!"移轉" zh!"額度帳戶" = true := by decide +kernel

/-- 氫氟碳化物管理辦法 第 2 條：「氫氟碳化物」的定義用到「產品」，「產品」的定義又用到「氫氟碳化物」 -/
theorem c_0476697a44 : circular (law_O0020141.defs [(2, 0)]) zh!"氫氟碳化物" zh!"產品" = true := by decide +kernel

/-- 工程安全設計及整體工程統合管理辦法 第 2 條：「工程施工」的定義用到「工程設計」，「工程設計」的定義又用到「工程施工」 -/
theorem c_4781098a7c : circular (law_N0060088.defs [(2, 0)]) zh!"工程施工" zh!"工程設計" = true := by decide +kernel

/-- 戒嚴時期不當叛亂暨匪諜審判案件補償條例 第 9 條：《戡亂時期檢肅匪諜條例》已廢止 -/
theorem m_60c03b4cdf : namesRepealed law_C0000012 zh!"戡亂時期檢肅匪諜條例" (law_F0120018.nodes (9, 0)) = true := by decide +kernel

/-- 戒嚴時期不當叛亂暨匪諜審判案件補償條例 第 15-2 條：《戡亂時期檢肅匪諜條例》已廢止 -/
theorem m_1bcff234f9 : namesRepealed law_C0000012 zh!"戡亂時期檢肅匪諜條例" (law_F0120018.nodes (15, 2)) = true := by decide +kernel

/-- 立法院組織法 第 33-2 條：《公務人員退休法》已廢止 -/
theorem m_fd95434616 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_A0010044.nodes (33, 2)) = true := by decide +kernel

/-- 懲戒法院組織法 第 27 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_f4a54925d4 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_A0010056.nodes (27, 0)) = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem m_9b28f84eb6 : namesRepealed law_C0000005 zh!"懲治盜匪條例" (law_C0010007.nodes (3, 0)) = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem m_c960a0c2bf : namesRepealed law_C0000005 zh!"懲治盜匪條例" (law_C0010017.nodes (3, 0)) = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《妨害國家總動員懲罰暫行條例》已廢止 -/
theorem m_ee17899f30 : namesRepealed law_C0000004 zh!"妨害國家總動員懲罰暫行條例" (law_C0010018.nodes (3, 0)) = true := by decide +kernel

/-- 農民健康保險條例 第 4 條：《農民健康保險監理委員會組織規程》已廢止 -/
theorem m_2d3a41d941 : namesRepealed law_D0050086 zh!"農民健康保險監理委員會組織規程" (law_D0050084.nodes (4, 0)) = true := by decide +kernel

/-- 國軍老舊眷村改建條例 第 16 條：《國民住宅條例》已廢止 -/
theorem m_387d7036f3 : namesRepealed law_D0070081 zh!"國民住宅條例" (law_F0140013.nodes (16, 0)) = true := by decide +kernel

/-- 關務人員人事條例 第 20 條：《公務人員退休法》已廢止 -/
theorem m_febd4ccb5a : namesRepealed law_S0080001 zh!"公務人員退休法" (law_G0350037.nodes (20, 0)) = true := by decide +kernel

/-- 教育人員任用條例 第 21 條：《公立學校職員升等考試規則》已廢止 -/
theorem m_eb86fdda0f : namesRepealed law_R0030041 zh!"公立學校職員升等考試規則" (law_H0150017.nodes (21, 0)) = true := by decide +kernel

/-- 行刑累進處遇條例 第 11 條：《受刑人調查分類辦法》已廢止 -/
theorem m_1cac280ce7 : namesRepealed law_I0040010 zh!"受刑人調查分類辦法" (law_I0040003.nodes (11, 0)) = true := by decide +kernel

/-- 專利審查官資格條例 第 5 條：《技術人員任用條例》已廢止 -/
theorem m_44afb48cb8 : namesRepealed law_S0020029 zh!"技術人員任用條例" (law_J0070009.nodes (5, 0)) = true := by decide +kernel

/-- 交通部基隆港務局港埠工程處組織條例 第 1 條：《交通部基隆港務局組織條例》已廢止 -/
theorem m_73a052d9af : namesRepealed law_K0000063 zh!"交通部基隆港務局組織條例" (law_K0000065.nodes (1, 0)) = true := by decide +kernel

/-- 交通部基隆港務局臺北港分局組織條例 第 1 條：《交通部基隆港務局組織條例》已廢止 -/
theorem m_d11ffa0888 : namesRepealed law_K0000063 zh!"交通部基隆港務局組織條例" (law_K0000069.nodes (1, 0)) = true := by decide +kernel

/-- 交通部高雄港務局棧埠管理處組織條例 第 1 條：《交通部高雄港務局組織條例》已廢止 -/
theorem m_a59f8da0ac : namesRepealed law_K0000074 zh!"交通部高雄港務局組織條例" (law_K0000075.nodes (1, 0)) = true := by decide +kernel

/-- 交通部花蓮港務局棧埠管理處組織條例 第 1 條：《交通部花蓮港務局組織條例》已廢止 -/
theorem m_9f49146406 : namesRepealed law_K0000079 zh!"交通部花蓮港務局組織條例" (law_K0000080.nodes (1, 0)) = true := by decide +kernel

/-- 道路交通管理處罰條例 第 37 條：《檢肅流氓條例》已廢止 -/
theorem m_72ff02f4a6 : namesRepealed law_D0080051 zh!"檢肅流氓條例" (law_K0040012.nodes (37, 0)) = true := by decide +kernel

/-- 藥事法 第 104-2 條：《醫療器材查驗登記審查準則》已廢止 -/
theorem m_c53dc7ae01 : namesRepealed law_L0030055 zh!"醫療器材查驗登記審查準則" (law_L0030001.nodes (104, 2)) = true := by decide +kernel

/-- 後備軍人轉任公職考試比敘條例 第 5-1 條：《國軍上校以上軍官外職停役轉任公務人員檢覈規則》已廢止 -/
theorem m_c01565aecc : namesRepealed law_R0030047 zh!"國軍上校以上軍官外職停役轉任公務人員檢覈規則" (law_R0030060.nodes (5, 1)) = true := by decide +kernel

/-- 就業保險法 第 6 條：《勞工保險失業給付實施辦法》已廢止 -/
theorem m_f17da37a45 : namesRepealed law_N0050013 zh!"勞工保險失業給付實施辦法" (law_N0050021.nodes (6, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例 第 10 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_0fd764bdbe : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080016.nodes (10, 0)) = true := by decide +kernel

/-- 全國戒嚴令 第 1 條：《動員戡亂時期臨時條款》已廢止 -/
theorem m_0e7239ef0b : namesRepealed law_A0000005 zh!"動員戡亂時期臨時條款" (law_A0000015.nodes (1, 0)) = true := by decide +kernel

/-- 行政院功能業務與組織調整條例 第 12 條：《公務人員資遣給與辦法》已廢止 -/
theorem m_689fde27a8 : namesRepealed law_S0080003 zh!"公務人員資遣給與辦法" (law_A0010091.nodes (12, 0)) = true := by decide +kernel

/-- 國營港務股份有限公司設置條例 第 12 條：《公務人員退休法》已廢止 -/
theorem m_3a97545654 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_K0000145.nodes (12, 0)) = true := by decide +kernel

/-- 教保服務人員條例 第 21 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_ba8ed0a7c7 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_H0070071.nodes (21, 0)) = true := by decide +kernel

/-- 金融科技發展與創新實驗條例 第 26 條：《電子票證發行管理條例》已廢止 -/
theorem m_e8d1bebe33 : namesRepealed law_G0380207 zh!"電子票證發行管理條例" (law_G0380254.nodes (26, 0)) = true := by decide +kernel

/-- 中央研究院研究所組織規程 第 19 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_b5eea9ba19 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_A0010019.nodes (19, 0)) = true := by decide +kernel

/-- 機關公文傳真作業辦法 第 14 條：《事務管理規則》已廢止 -/
theorem m_f276f2113c : namesRepealed law_A0030027 zh!"事務管理規則" (law_A0030031.nodes (14, 0)) = true := by decide +kernel

/-- 土地登記規則 第 35 條：《國民住宅條例》已廢止 -/
theorem m_7b60a84f8f : namesRepealed law_D0070081 zh!"國民住宅條例" (law_D0060003.nodes (35, 0)) = true := by decide +kernel

/-- 非都市土地使用管制規則 第 22 條：《獎勵投資條例》已廢止 -/
theorem m_942e86e977 : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_D0060013.nodes (22, 0)) = true := by decide +kernel

/-- 土地徵收未受領補償費保管辦法 第 4 條：《中央政府各機關專戶存管款項收支管理辦法》已廢止 -/
theorem m_e4046f0ff3 : namesRepealed law_G0320010 zh!"中央政府各機關專戶存管款項收支管理辦法" (law_D0060060.nodes (4, 0)) = true := by decide +kernel

/-- 建築技術規則建築設計施工編 第 269 條：《促進產業升級條例》已廢止 -/
theorem m_29a252aa02 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_D0070115.nodes (269, 0)) = true := by decide +kernel

/-- 駐衛警察人員退職補償金發給辦法 第 6 條：《公務人員撫卹法》已廢止 -/
theorem m_52cf17c702 : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_D0080104.nodes (6, 0)) = true := by decide +kernel

/-- 退伍除役軍官士官退除給與其他現金給與補償金發給辦法 第 2 條：《陸海空軍士官服役條例》已廢止 -/
theorem m_10ed7a7356 : namesRepealed law_F0040005 zh!"陸海空軍士官服役條例" (law_F0030034.nodes (2, 0)) = true := by decide +kernel

/-- 退伍除役軍官士官退除給與其他現金給與補償金發給辦法 第 3 條：《陸海空軍士官服役條例》已廢止 -/
theorem m_d4aac2361c : namesRepealed law_F0040005 zh!"陸海空軍士官服役條例" (law_F0030034.nodes (3, 0)) = true := by decide +kernel

/-- 原臺灣省菸酒公賣局現職人員離退辦法 第 4 條：《臺灣省政府所屬省營事業機構人員退休撫卹及資遣辦法》已廢止 -/
theorem m_2dac47bb73 : namesRepealed law_S0080041 zh!"臺灣省政府所屬省營事業機構人員退休撫卹及資遣辦法" (law_G0330028.nodes (4, 0)) = true := by decide +kernel

/-- 營利事業委託會計師查核簽證申報所得稅辦法 第 3 條：《促進產業升級條例》已廢止 -/
theorem m_26ceb7687d : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_G0340009.nodes (3, 0)) = true := by decide +kernel

/-- 金融機構間資金移轉帳務清算之金融資訊服務事業許可及管理辦法 第 5 條：《電子票證發行管理條例》已廢止 -/
theorem m_a0d03b993e : namesRepealed law_G0380207 zh!"電子票證發行管理條例" (law_G0380085.nodes (5, 0)) = true := by decide +kernel

/-- 九二一地震災區國私有土地交換作業辦法 第 1 條：《九二一震災重建暫行條例》已廢止 -/
theorem m_481a466ee8 : namesRepealed law_A0030110 zh!"九二一震災重建暫行條例" (law_G0370017.nodes (1, 0)) = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 24 條：《保險公司設立標準》已廢止 -/
theorem m_8c323d6306 : namesRepealed law_G0390013 zh!"保險公司設立標準" (law_G0400028.nodes (24, 0)) = true := by decide +kernel

/-- 各級學校藝術推廣教育實施辦法 第 5 條：《專科學校推廣教育實施辦法》已廢止 -/
theorem m_60afb2e781 : namesRepealed law_H0040012 zh!"專科學校推廣教育實施辦法" (law_H0020043.nodes (5, 0)) = true := by decide +kernel

/-- 九二一地震災區歷史建築修復工程採購辦法 第 1 條：《九二一震災重建暫行條例》已廢止 -/
theorem m_91fe1139d7 : namesRepealed law_A0030110 zh!"九二一震災重建暫行條例" (law_H0170027.nodes (1, 0)) = true := by decide +kernel

/-- 仲裁機構組織與調解程序及費用規則 第 27 條：《民事訴訟費用法》已廢止 -/
theorem m_369fa1dd34 : namesRepealed law_B0010003 zh!"民事訴訟費用法" (law_I0020016.nodes (27, 0)) = true := by decide +kernel

/-- 保安處分累進處遇規程 第 14 條：《竊盜犯贓物犯保安處分條例》已廢止 -/
theorem m_ee1f25726d : namesRepealed law_I0030004 zh!"竊盜犯贓物犯保安處分條例" (law_I0040026.nodes (14, 0)) = true := by decide +kernel

/-- 保安處分累進處遇規程 第 18 條：《竊盜犯贓物犯保安處分條例》已廢止 -/
theorem m_8ae5bb97ff : namesRepealed law_I0030004 zh!"竊盜犯贓物犯保安處分條例" (law_I0040026.nodes (18, 0)) = true := by decide +kernel

/-- 臺灣省自來水股份有限公司暫行組織規程（新 90.03.14 訂定） 第 1 條：《臺灣省政府功能業務與組織調整暫行條例》已廢止 -/
theorem m_cb0ec40ac7 : namesRepealed law_A0040012 zh!"臺灣省政府功能業務與組織調整暫行條例" (law_J0000073.nodes (1, 0)) = true := by decide +kernel

/-- 公營事業移轉民營條例施行細則 第 19 條：《公務人員退休法》已廢止 -/
theorem m_c48c440e11 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_J0120045.nodes (19, 0)) = true := by decide +kernel

/-- 工廠管理輔導法施行細則 第 16 條：《促進產業升級條例》已廢止 -/
theorem m_9fa2cdaa3a : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_J0030068.nodes (16, 0)) = true := by decide +kernel

/-- 農田水利會人事管理規則 第 78 條：《公務人員撫卹法》已廢止 -/
theorem m_c7fd17b6bf : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_M0100002.nodes (78, 0)) = true := by decide +kernel

/-- 戰區軍郵設置辦法 第 15 條：《軍事徵用法》已廢止 -/
theorem m_7c028361eb : namesRepealed law_F0070004 zh!"軍事徵用法" (law_K0000008.nodes (15, 0)) = true := by decide +kernel

/-- 交通事業人員撫卹規則 第 14 條：《國內出差旅費規則》已廢止 -/
theorem m_e3d4d597fa : namesRepealed law_T0020003 zh!"國內出差旅費規則" (law_K0020010.nodes (14, 0)) = true := by decide +kernel

/-- 電信事業網路互連管理辦法 第 2 條：《平等接取服務管理辦法》已廢止 -/
theorem m_2f32a5ca03 : namesRepealed law_K0060065 zh!"平等接取服務管理辦法" (law_K0060029.nodes (2, 0)) = true := by decide +kernel

/-- 第二類電信事業管理規則 第 16-1 條：《號碼可攜服務管理辦法》已廢止 -/
theorem m_250e4a6468 : namesRepealed law_K0060070 zh!"號碼可攜服務管理辦法" (law_K0060038.nodes (16, 1)) = true := by decide +kernel

/-- 第二類電信事業管理規則 第 28 條：《電信號碼管理辦法》已廢止 -/
theorem m_0204a28268 : namesRepealed law_K0060066 zh!"電信號碼管理辦法" (law_K0060038.nodes (28, 0)) = true := by decide +kernel

/-- 第二類電信事業管理規則 第 28 條：《號碼可攜服務管理辦法》已廢止 -/
theorem m_26a815b2d5 : namesRepealed law_K0060070 zh!"號碼可攜服務管理辦法" (law_K0060038.nodes (28, 0)) = true := by decide +kernel

/-- 固定通信業務管理規則 第 44 條：《電信普及服務管理辦法》已廢止 -/
theorem m_765d733d46 : namesRepealed law_K0060059 zh!"電信普及服務管理辦法" (law_K0060050.nodes (44, 0)) = true := by decide +kernel

/-- 廣播電視節目中繼電臺設置使用管理辦法 第 21 條：《電波監理業務管理辦法》已廢止 -/
theorem m_dfbfc89c8a : namesRepealed law_K0060013 zh!"電波監理業務管理辦法" (law_K0060052.nodes (21, 0)) = true := by decide +kernel

/-- 船舶設備規則 第 224 條：《海水污染管理規則》已廢止 -/
theorem m_74fe19f6d8 : namesRepealed law_K0080007 zh!"海水污染管理規則" (law_K0070016.nodes (224, 0)) = true := by decide +kernel

/-- 藥事法施行細則 第 31 條：《醫療器材查驗登記審查準則》已廢止 -/
theorem m_9a3619a466 : namesRepealed law_L0030055 zh!"醫療器材查驗登記審查準則" (law_L0030002.nodes (31, 0)) = true := by decide +kernel

/-- 農會總幹事遴選辦法 第 17 條：《農業財團法人監督準則》已廢止 -/
theorem m_15935d80ac : namesRepealed law_M0020007 zh!"農業財團法人監督準則" (law_M0090010.nodes (17, 0)) = true := by decide +kernel

/-- 行政院大陸委員會會議規則 第 10 條：《國家機密保護辦法》已廢止 -/
theorem m_6a8d5f6204 : namesRepealed law_I0060001 zh!"國家機密保護辦法" (law_Q0000004.nodes (10, 0)) = true := by decide +kernel

/-- 臺灣地區與大陸地區人民關係條例施行細則 第 31 條：《學校教職員退休條例》已廢止 -/
theorem m_0cbe8e1583 : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_Q0010002.nodes (31, 0)) = true := by decide +kernel

/-- 聘用人員聘用條例施行細則 第 7 條：《國外出差旅費規則》已廢止 -/
theorem m_ea9fe1f327 : namesRepealed law_T0020004 zh!"國外出差旅費規則" (law_S0020015.nodes (7, 0)) = true := by decide +kernel

/-- 公教人員保險法施行細則 第 71 條：《私立學校教職員保險條例》已廢止 -/
theorem m_cf6b8915f9 : namesRepealed law_H0150013 zh!"私立學校教職員保險條例" (law_S0070002.nodes (71, 0)) = true := by decide +kernel

/-- 臺灣鐵路事業人員退休規則 第 12 條：《國內出差旅費規則》已廢止 -/
theorem m_4511a8ed47 : namesRepealed law_T0020003 zh!"國內出差旅費規則" (law_S0080042.nodes (12, 0)) = true := by decide +kernel

/-- 期貨顧問事業管理規則 第 19 條：《國外期貨交易法》已廢止 -/
theorem m_e1bcd79692 : namesRepealed law_G0400102 zh!"國外期貨交易法" (law_G0400115.nodes (19, 0)) = true := by decide +kernel

/-- 產業園區污水下水道系統廢污水處理及排放改善輔導辦法 第 3 條：《獎勵投資條例》已廢止 -/
theorem m_ce51ee2e1f : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_J0030072.nodes (3, 0)) = true := by decide +kernel

/-- 中央銀行及中央存款保險股份有限公司現職金融檢查人員轉任行政院金融監督管理委員會及所屬機關比照改任官職等級及退撫事項辦法 第 4 條：《公務人員退休法》已廢止 -/
theorem m_29e09bd656 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080018.nodes (4, 0)) = true := by decide +kernel

/-- 支領月退休給與之公務人員赴大陸地區長期居住改領停領及恢復退休給與處理辦法 第 7 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_0a3a5b5de4 : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080019.nodes (7, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 8 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_8651d61aaa : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080020.nodes (8, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 38 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_3bc708b8cf : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080020.nodes (38, 0)) = true := by decide +kernel

/-- 經濟部能源委員會現職人員轉任經濟部能源局比照改任官職等級及退撫事項辦法 第 4 條：《公務人員退休法》已廢止 -/
theorem m_03e6cc5a4f : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080023.nodes (4, 0)) = true := by decide +kernel

/-- 支領月退休給與之公立學校教職員赴大陸地區長期居住改領停領及恢復退休給與處理辦法 第 2 條：《學校教職員退休條例》已廢止 -/
theorem m_94712be5c7 : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_H0150027.nodes (2, 0)) = true := by decide +kernel

/-- 交通部臺灣鐵路管理局臺中工務段辦事細則 第 7 條：《事務管理規則》已廢止 -/
theorem m_6c7d46d7bd : namesRepealed law_A0030027 zh!"事務管理規則" (law_K0010093.nodes (7, 0)) = true := by decide +kernel

/-- 交通部臺灣鐵路管理局臺東工務段辦事細則 第 7 條：《事務管理規則》已廢止 -/
theorem m_f457919fa2 : namesRepealed law_A0030027 zh!"事務管理規則" (law_K0010097.nodes (7, 0)) = true := by decide +kernel

/-- 無線寬頻接取業務管理規則 第 64 條：《平等接取服務管理辦法》已廢止 -/
theorem m_b6d105f6a5 : namesRepealed law_K0060065 zh!"平等接取服務管理辦法" (law_K0060080.nodes (64, 0)) = true := by decide +kernel

/-- 國民年金法施行細則 第 43-1 條：《陸海空軍退伍除役官兵退除給與及保險退伍給付優惠儲蓄存款辦法》已廢止 -/
theorem m_cd59cf318b : namesRepealed law_F0110004 zh!"陸海空軍退伍除役官兵退除給與及保險退伍給付優惠儲蓄存款辦法" (law_D0050167.nodes (43, 1)) = true := by decide +kernel

/-- 聽力師法施行細則 第 12 條：《少年福利法》已廢止 -/
theorem m_be6573f9aa : namesRepealed law_D0050024 zh!"少年福利法" (law_L0020159.nodes (12, 0)) = true := by decide +kernel

/-- 齒模製造技術員從業管理辦法 第 2 條：《齒模製造技術員管理辦法》已廢止 -/
theorem m_dbf0ee9831 : namesRepealed law_L0020005 zh!"齒模製造技術員管理辦法" (law_L0020161.nodes (2, 0)) = true := by decide +kernel

/-- 直轄市縣市選舉委員會組織準則 第 9 條：《直轄市選舉委員會組織規程》已廢止 -/
theorem m_46077b5579 : namesRepealed law_D0000050 zh!"直轄市選舉委員會組織規程" (law_D0000157.nodes (9, 0)) = true := by decide +kernel

/-- 產業創新條例施行細則 第 2 條：《獎勵投資條例》已廢止 -/
theorem m_761d5b42cf : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_J0040055.nodes (2, 0)) = true := by decide +kernel

/-- 行政院功能業務與組織調整暫行條例施行期間各機關依組織法規聘任人員權益保障處理辦法 第 4 條：《公務人員退休法》已廢止 -/
theorem m_73978a1a75 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0110041.nodes (4, 0)) = true := by decide +kernel

/-- 行政院功能業務與組織調整暫行條例施行期間各機關依組織法規聘任人員權益保障處理辦法 第 5 條：《公務人員資遣給與辦法》已廢止 -/
theorem m_48c9aaecf1 : namesRepealed law_S0080003 zh!"公務人員資遣給與辦法" (law_S0110041.nodes (5, 0)) = true := by decide +kernel

/-- 政府各機關協助國家情報工作應配合事項辦法 第 6 條：《學校教職員退休條例》已廢止 -/
theorem m_c9d3e6dde0 : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_A0020154.nodes (6, 0)) = true := by decide +kernel

/-- 交通部各港務局及所屬機構隨同轉調臺灣港務股份有限公司繼續任用人員人事管理辦法 第 7 條：《公務人員退休法》已廢止 -/
theorem m_f5f801964f : namesRepealed law_S0080001 zh!"公務人員退休法" (law_K0080033.nodes (7, 0)) = true := by decide +kernel

/-- 特種勤務條例施行細則 第 21 條：《警察人員使用警械致人傷亡財產損失醫療費慰撫金補償金喪葬費支給標準》已廢止 -/
theorem m_1fe2fbac70 : namesRepealed law_D0080018 zh!"警察人員使用警械致人傷亡財產損失醫療費慰撫金補償金喪葬費支給標準" (law_A0030270.nodes (21, 0)) = true := by decide +kernel

/-- 行動寬頻業務管理規則 第 62 條：《電信普及服務管理辦法》已廢止 -/
theorem m_4196ec2d86 : namesRepealed law_K0060059 zh!"電信普及服務管理辦法" (law_K0060091.nodes (62, 0)) = true := by decide +kernel

/-- 行動寬頻業務管理規則 第 80 條：《號碼可攜服務管理辦法》已廢止 -/
theorem m_91b75acc48 : namesRepealed law_K0060070 zh!"號碼可攜服務管理辦法" (law_K0060091.nodes (80, 0)) = true := by decide +kernel

/-- 勞工保險監理委員會現職人員轉任勞動部暨勞工保險局現職人員轉任勞動部勞工保險局、勞動部職業安全衛生署與勞動部勞動基金運用局比照改任官職等級及退撫事項辦法 第 4 條：《公務人員退休法》已廢止 -/
theorem m_04a3d972bb : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080031.nodes (4, 0)) = true := by decide +kernel

/-- 法官退養金給與辦法 第 7 條：《公務人員退休法》已廢止 -/
theorem m_677939bba7 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080032.nodes (7, 0)) = true := by decide +kernel

/-- 公立國民小學及國民中學變更或停辦準則 第 11 條：《事務管理規則》已廢止 -/
theorem m_14c2cc0d0e : namesRepealed law_A0030027 zh!"事務管理規則" (law_H0070070.nodes (11, 0)) = true := by decide +kernel

/-- 公務人員退休資遣撫卹法施行細則 第 9 條：《公務人員退休法》已廢止 -/
theorem m_ac8f1aa711 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080035.nodes (9, 0)) = true := by decide +kernel

/-- 公務人員退休資遣撫卹法施行細則 第 33 條：《公務人員退休法》已廢止 -/
theorem m_1c85d196db : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080035.nodes (33, 0)) = true := by decide +kernel

/-- 公務人員退休資遣撫卹法施行細則 第 100 條：《公務人員退休法》已廢止 -/
theorem m_5f6b71bddc : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080035.nodes (100, 0)) = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 9 條：《學校教職員退休條例》已廢止 -/
theorem m_55b036cb06 : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_H0150051.nodes (9, 0)) = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 29 條：《學校教職員退休條例》已廢止 -/
theorem m_b067c82def : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_H0150051.nodes (29, 0)) = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 52 條：《學校教職員退休條例施行細則》已廢止 -/
theorem m_2522d1e5ad : namesRepealed law_H0150005 zh!"學校教職員退休條例施行細則" (law_H0150051.nodes (52, 0)) = true := by decide +kernel

/-- 公立學校退休教職員一次退休金及養老給付優惠存款辦法（107.06.29訂定） 第 3 條：《學校教職員退休條例》已廢止 -/
theorem m_fa7e65dd5d : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_H0150054.nodes (3, 0)) = true := by decide +kernel

/-- 原住民族委員會對受嚴重特殊傳染性肺炎影響原住民族產業事業振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem m_8155428f33 : namesRepealed law_L0050039 zh!"嚴重特殊傳染性肺炎防治及紓困振興特別條例" (law_D0130044.nodes (1, 0)) = true := by decide +kernel

/-- 勞動部對受嚴重特殊傳染性肺炎影響勞工紓困辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem m_9d1697732c : namesRepealed law_L0050039 zh!"嚴重特殊傳染性肺炎防治及紓困振興特別條例" (law_N0020022.nodes (1, 0)) = true := by decide +kernel

/-- 國家通訊傳播委員會對廣播電視事業協助播送嚴重特殊傳染性肺炎防疫訊息所受影響補貼辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem m_89710bf862 : namesRepealed law_L0050039 zh!"嚴重特殊傳染性肺炎防治及紓困振興特別條例" (law_K0060152.nodes (1, 0)) = true := by decide +kernel

/-- 全民共享經濟成果普發現金辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem m_bb7c12f613 : namesRepealed law_A0030343 zh!"疫後強化經濟與社會韌性及全民共享經濟成果特別條例" (law_G0320037.nodes (1, 0)) = true := by decide +kernel

/-- 衛生福利部關懷弱勢加發生活補助及擴大實（食）物銀行補助辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem m_599ae31042 : namesRepealed law_A0030343 zh!"疫後強化經濟與社會韌性及全民共享經濟成果特別條例" (law_D0050212.nodes (1, 0)) = true := by decide +kernel

/-- 農業部執行疫後強化農業韌性及農漁民協助措施辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem m_ce61e0a1d9 : namesRepealed law_A0030343 zh!"疫後強化經濟與社會韌性及全民共享經濟成果特別條例" (law_M0020038.nodes (1, 0)) = true := by decide +kernel

/-- 聽力師法 第 32 條：「第二十三第二項」少了「條」字 -/
theorem w_fb234b083b : hasMissingWord (law_L0020149.lines (32, 0)) zh!"第二十三第二項" zh!"第二十三條第二項" = true := by decide +kernel

/-- 海洋污染防治法施行細則 第 16 條：「第三十三第一項」少了「條」字 -/
theorem w_04d168c530 : hasMissingWord (law_O0040027.lines (16, 0)) zh!"第三十三第一項" zh!"第三十三條第一項" = true := by decide +kernel

/-- 智慧財產案件審理細則 第 48 條：「第三十六第三項」少了「條」字 -/
theorem w_fde775addd : hasMissingWord (law_A0030222.lines (48, 0)) zh!"第三十六第三項" zh!"第三十六條第三項" = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 39 條：「第七十九第一項」少了「條」字 -/
theorem w_f4eaca7546 : hasMissingWord (law_H0150051.lines (39, 0)) zh!"第七十九第一項" zh!"第七十九條第一項" = true := by decide +kernel
end TaiwanLaw.Statutes
