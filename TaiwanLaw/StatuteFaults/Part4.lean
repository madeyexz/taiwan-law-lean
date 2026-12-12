-- Written by scripts/statutes.py from the Laws & Regulations Database. Do not edit.
import TaiwanLaw.StatuteFaults.Data

set_option maxRecDepth 100000

namespace TaiwanLaw.Statutes

/-- Lean reads the same paragraphs, items and sub-items from 《全國戒嚴令》 as the script. -/
theorem parse_A0000015 : law_A0000015.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《立法院組織法》 as the script. -/
theorem parse_A0010044 : law_A0010044.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((33, 1), false, [[]]), ((33, 2), false, [[], [0, 0, 0, 0, 0, 0], [], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《懲戒法院組織法》 as the script. -/
theorem parse_A0010056 : law_A0010056.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((27, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行政院公共工程委員會辦事細則》 as the script. -/
theorem parse_A0020047 : law_A0020047.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((25, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國家元勛發給特卹金標準》 as the script. -/
theorem parse_A0030010 : law_A0030010.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《在中華民國專屬經濟海域或大陸礁層建造使用改變拆除人工島嶼設施或結構許可辦法》 as the script. -/
theorem parse_A0030122 : law_A0030122.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《智慧財產案件審理細則》 as the script. -/
theorem parse_A0030222 : law_A0030222.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((47, 0), false, [[], []]), ((48, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《法院庭長遴任辦法》 as the script. -/
theorem parse_A0030260 : law_A0030260.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《資通安全管理法》 as the script. -/
theorem parse_A0030297 : law_A0030297.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((16, 0), false, [[], [], []]), ((18, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《強制執行法》 as the script. -/
theorem parse_B0010004 : law_B0010004.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((18, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《各級法院辦理民事事件遠距審理及文書傳送辦法》 as the script. -/
theorem parse_B0010033 : law_B0010033.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《懲治走私條例》 as the script. -/
theorem parse_C0000006 : law_C0000006.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中華民國六十四年罪犯減刑條例》 as the script. -/
theorem parse_C0010007 : law_C0010007.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0]]), ((4, 0), false, [[0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《戒治處分執行條例》 as the script. -/
theorem parse_C0010023 : law_C0010023.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《直轄市縣市選舉委員會組織準則》 as the script. -/
theorem parse_D0000157 : law_D0000157.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《殯葬管理條例》 as the script. -/
theorem parse_D0020040 : law_D0020040.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《替代役役男撫卹實施辦法》 as the script. -/
theorem parse_D0040025 : law_D0040025.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《農民健康保險條例》 as the script. -/
theorem parse_D0050084 : law_D0050084.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國民年金法施行細則》 as the script. -/
theorem parse_D0050167 : law_D0050167.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((43, 1), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《土地登記規則》 as the script. -/
theorem parse_D0060003 : law_D0060003.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((29, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]), ((35, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《農村社區土地重劃條例施行細則》 as the script. -/
theorem parse_D0060045 : law_D0060045.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((30, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《地籍清理條例施行細則》 as the script. -/
theorem parse_D0060107 : law_D0060107.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((33, 0), false, [[0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《都市計畫法臺灣省施行細則（89.12.29 訂定）》 as the script. -/
theorem parse_D0070012 : law_D0070012.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((22, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《建築技術規則建築設計施工編》 as the script. -/
theorem parse_D0070115 : law_D0070115.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 6, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0]]), ((102, 0), false, [[0, 0, 0, 0, 0]]), ((114, 0), false, [[3, 4]]), ((115, 0), false, [[2, 0, 0]]), ((174, 0), false, [[]]), ((175, 0), false, [[]]), ((269, 0), false, [[0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法》 as the script. -/
theorem parse_D0070184 : law_D0070184.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《槍砲彈藥刀械管制條例》 as the script. -/
theorem parse_D0080047 : law_D0080047.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((11, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《內政部移民署實施面談辦法》 as the script. -/
theorem parse_D0080171 : law_D0080171.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《消防法》 as the script. -/
theorem parse_D0120001 : law_D0120001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[], [], [], [], []]), ((12, 0), false, [[], [], [], [], [], []]), ((21, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《原住民族工作權保障法施行細則》 as the script. -/
theorem parse_D0130007 : law_D0130007.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《退伍除役軍官士官退除給與其他現金給與補償金發給辦法》 as the script. -/
theorem parse_F0030034 : law_F0030034.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[2, 0, 2], []]), ((3, 0), false, [[0, 0, 0, 0]]), ((14, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《妨害兵役治罪條例》 as the script. -/
theorem parse_F0120002 : law_F0120002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國軍老舊眷村改建條例》 as the script. -/
theorem parse_F0140013 : law_F0140013.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((16, 0), false, [[], [], []]), ((23, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《財政部對受嚴重特殊傳染性肺炎影響發生營運困難公益彩券經銷商紓困辦法》 as the script. -/
theorem parse_G0320035 : law_G0320035.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《所得稅法》 as the script. -/
theorem parse_G0340003 : law_G0340003.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], []]), ((66, 3), false, [[]]), ((66, 9), false, [[], [0, 0, 0, 0, 0, 0, 0, 0], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《民間機構參與重大公共建設適用投資抵減辦法》 as the script. -/
theorem parse_G0340058 : law_G0340058.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((12, 0), false, [[0, 0, 0], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《所得基本稅額條例》 as the script. -/
theorem parse_G0340115 : law_G0340115.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((12, 0), false, [[0, 0, 2, 0, 0], [], [], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《購買新小型汽機車及中古汽機車報廢或出口換購新車減徵退還新車貨物稅辦法》 as the script. -/
theorem parse_G0340140 : law_G0340140.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0]]), ((3, 0), false, [[]]), ((4, 0), false, [[0, 0, 0], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《個人適用企業併購法延緩課徵所得稅辦法》 as the script. -/
theorem parse_G0340169 : law_G0340169.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[2, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《貨物通關自動化實施辦法》 as the script. -/
theorem parse_G0350044 : law_G0350044.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《銀行法》 as the script. -/
theorem parse_G0380001 : law_G0380001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((60, 0), false, [[]]), ((79, 0), false, [[]]), ((84, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《金融機構間資金移轉帳務清算之金融資訊服務事業許可及管理辦法》 as the script. -/
theorem parse_G0380085 : law_G0380085.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《洗錢防制法》 as the script. -/
theorem parse_G0380131 : law_G0380131.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[0, 0, 0], [0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《電子支付機構管理條例》 as the script. -/
theorem parse_G0380237 : law_G0380237.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 2, 3]]), ((14, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《保險法》 as the script. -/
theorem parse_G0390002 : law_G0390002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《保險公證人管理規則》 as the script. -/
theorem parse_G0390069 : law_G0390069.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《證券投資信託基金管理辦法（93.10.30 訂定）》 as the script. -/
theorem parse_G0400082 : law_G0400082.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((55, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《期貨顧問事業管理規則》 as the script. -/
theorem parse_G0400115 : law_G0400115.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((19, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國立臺灣圖書館處務規程》 as the script. -/
theorem parse_H0010050 : law_H0010050.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《高級中等學校建教合作實施及建教生權益保障法》 as the script. -/
theorem parse_H0060042 : law_H0060042.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《幼兒園及其分班基本設施設備標準》 as the script. -/
theorem parse_H0070037 : law_H0070037.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((29, 0), false, [[0, 0], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公立國民小學及國民中學變更或停辦準則》 as the script. -/
theorem parse_H0070070 : law_H0070070.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 5, 2, 0, 0, 0, 0]]), ((11, 0), false, [[], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《特殊教育法》 as the script. -/
theorem parse_H0080027 : law_H0080027.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《運動彩券管理辦法》 as the script. -/
theorem parse_H0120053 : law_H0120053.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((11, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《支領月退休給與之公立學校教職員赴大陸地區長期居住改領停領及恢復退休給與處理辦法》 as the script. -/
theorem parse_H0150027 : law_H0150027.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《太空發展法》 as the script. -/
theorem parse_H0160078 : law_H0160078.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《九二一地震災區歷史建築修復工程採購辦法》 as the script. -/
theorem parse_H0170027 : law_H0170027.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[], []]), ((12, 0), false, [[0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《文化部執行疫後振興藝文產業及藝文消費措施辦法》 as the script. -/
theorem parse_H0170541 : law_H0170541.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]]), ((5, 0), false, [[0, 0, 0, 0], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《仲裁機構組織與調解程序及費用規則》 as the script. -/
theorem parse_I0020016 : law_I0020016.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((27, 0), false, [[], [], []]), ((52, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《洗錢防制法第十七條第四項申報通報資料管理運用辦法》 as the script. -/
theorem parse_I0030064 : law_I0030064.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《少年輔育院學生接見規則》 as the script. -/
theorem parse_I0040022 : law_I0040022.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《受刑人及被告補償金發給辦法》 as the script. -/
theorem parse_I0040047 : law_I0040047.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《臺灣省自來水股份有限公司暫行組織規程（新 90.03.14 訂定）》 as the script. -/
theorem parse_J0000073 : law_J0000073.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《用戶用電設備裝置規則》 as the script. -/
theorem parse_J0030018 : law_J0030018.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((179, 0), false, [[2, 0]]), ((248, 0), false, [[0, 0, 0]]), ((537, 0), false, [[], [], [5, 2, 0], [5, 5, 0]]), ((613, 0), false, [[], [], [0, 0]]), ((712, 0), false, [[0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《冷凍空調業管理條例》 as the script. -/
theorem parse_J0030079 : law_J0030079.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[3, 3, 3, 3]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《產業園區用地變更規劃辦法》 as the script. -/
theorem parse_J0030114 : law_J0030114.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((35, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《數位發展部協助產業創新活動補助獎勵及輔導辦法》 as the script. -/
theorem parse_J0030155 : law_J0030155.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《產業創新條例施行細則》 as the script. -/
theorem parse_J0040055 : law_J0040055.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《著作權法》 as the script. -/
theorem parse_J0070017 : law_J0070017.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((47, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《水利法施行細則》 as the script. -/
theorem parse_J0110002 : law_J0110002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((46, 0), false, [[]]), ((55, 2), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《加油站設置管理規則（91.01.16訂定）》 as the script. -/
theorem parse_J0120032 : law_J0120032.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《加氣站設置管理規則（91.01.16訂定）》 as the script. -/
theorem parse_J0120052 : law_J0120052.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《天然氣事業法》 as the script. -/
theorem parse_J0130045 : law_J0130045.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((59, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《小水力發電示範獎勵辦法》 as the script. -/
theorem parse_J0130100 : law_J0130100.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《因應嚴重特殊傳染性肺炎振興三倍券發放辦法》 as the script. -/
theorem parse_J0140019 : law_J0140019.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《游離輻射防護法》 as the script. -/
theorem parse_J0160009 : law_J0160009.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《低放射性廢棄物最終處置設施場址設置條例》 as the script. -/
theorem parse_J0160079 : law_J0160079.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部公路總局各區監理所組織通則》 as the script. -/
theorem parse_K0000061 : law_K0000061.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部基隆港務局船舶管理所組織條例》 as the script. -/
theorem parse_K0000067 : law_K0000067.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺中港務局港埠工程處組織條例》 as the script. -/
theorem parse_K0000072 : law_K0000072.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部高雄港務局各地辦事處組織通則》 as the script. -/
theorem parse_K0000077 : law_K0000077.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部高雄港務局港埠工程處組織條例》 as the script. -/
theorem parse_K0000082 : law_K0000082.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺中港務局辦事細則》 as the script. -/
theorem parse_K0010056 : law_K0010056.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺灣鐵路管理局宜蘭工務段辦事細則》 as the script. -/
theorem parse_K0010091 : law_K0010091.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺灣鐵路管理局高雄工務段辦事細則》 as the script. -/
theorem parse_K0010095 : law_K0010095.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部廢品處理辦法》 as the script. -/
theorem parse_K0020004 : law_K0020004.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部促進公共運輸使用補助辦法》 as the script. -/
theorem parse_K0020070 : law_K0020070.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公路法》 as the script. -/
theorem parse_K0040001 : law_K0040001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《道路交通安全講習辦法》 as the script. -/
theorem parse_K0040017 : law_K0040017.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((11, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《專用電信設置使用及連接公共通信系統管理辦法》 as the script. -/
theorem parse_K0060015 : law_K0060015.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((13, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《廣播電視業者設置地球電臺管理辦法》 as the script. -/
theorem parse_K0060031 : law_K0060031.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((25, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《第二類電信事業管理規則》 as the script. -/
theorem parse_K0060038 : law_K0060038.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((16, 1), false, [[0, 0, 0, 0], [], [], [], [], [], [], [], [], [], []]), ((28, 0), false, [[], [], [], [], [], []]), ((30, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《廣播電視節目中繼電臺設置使用管理辦法》 as the script. -/
theorem parse_K0060052 : law_K0060052.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((21, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《廣播事業設立許可辦法》 as the script. -/
theorem parse_K0060098 : law_K0060098.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((48, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《電信管制射頻器材審驗管理辦法》 as the script. -/
theorem parse_K0060137 : law_K0060137.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《船舶設備規則》 as the script. -/
theorem parse_K0070016 : law_K0070016.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((59, 0), false, [[]]), ((60, 0), false, [[0, 0, 0, 0]]), ((212, 0), false, [[]]), ((216, 0), false, [[0, 0]]), ((223, 0), false, [[0, 0, 0]]), ((224, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《液化氣體船構造與設備規則》 as the script. -/
theorem parse_K0070038 : law_K0070038.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 5, 12, 0, 0, 2, 0, 0, 0, 0, 0, 0]]), ((15, 0), false, [[3, 3, 2]]), ((17, 0), false, [[0, 2, 0, 2], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部各港務局及所屬機構隨同轉調臺灣港務股份有限公司繼續任用人員人事管理辦法》 as the script. -/
theorem parse_K0080033 : law_K0080033.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《航空產品與其各項裝備及零組件適航維修管理規則》 as the script. -/
theorem parse_K0090010 : law_K0090010.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 2, 2, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《發展觀光條例》 as the script. -/
theorem parse_K0110001 : law_K0110001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[], []]), ((8, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部加速擴大吸引國際觀光客獎勵補助辦法》 as the script. -/
theorem parse_K0110051 : law_K0110051.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中醫藥發展法》 as the script. -/
theorem parse_L0000097 : law_L0000097.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《職能治療師法》 as the script. -/
theorem parse_L0020039 : law_L0020039.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((22, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《醫療機構電子病歷製作及管理辦法》 as the script. -/
theorem parse_L0020121 : law_L0020121.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《聽力師法施行細則》 as the script. -/
theorem parse_L0020159 : law_L0020159.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((12, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《再生醫療技術及指定製劑管理辦法》 as the script. -/
theorem parse_L0020250 : law_L0020250.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《管制藥品管理條例》 as the script. -/
theorem parse_L0030010 : law_L0030010.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((42, 1), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《藥品回收處理辦法》 as the script. -/
theorem parse_L0030079 : law_L0030079.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[], [0, 2, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《再生醫療製劑查驗登記及許可審查準則》 as the script. -/
theorem parse_L0030147 : law_L0030147.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[]]), ((3, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《執行第五類傳染病防治工作致傷病或死亡補助辦法》 as the script. -/
theorem parse_L0050027 : law_L0050027.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《長期照顧服務機構設立許可及管理辦法》 as the script. -/
theorem parse_L0070044 : law_L0070044.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 1), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《農產品批發市場管理辦法》 as the script. -/
theorem parse_M0030072 : law_M0030072.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((18, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《漁船兼營珊瑚漁業管理辦法》 as the script. -/
theorem parse_M0050038 : law_M0050038.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((19, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《漁船從事魷釣漁撈作業管理辦法》 as the script. -/
theorem parse_M0050063 : law_M0050063.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((39, 1), false, [[0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《飼料或飼料添加物輸入查驗辦法》 as the script. -/
theorem parse_M0060091 : law_M0060091.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國家食農教育傑出貢獻獎獎勵辦法》 as the script. -/
theorem parse_M0090040 : law_M0090040.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[2, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《勞動部對受嚴重特殊傳染性肺炎影響勞工紓困辦法》 as the script. -/
theorem parse_N0020022 : law_N0020022.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《就業保險法》 as the script. -/
theorem parse_N0050021 : law_N0050021.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《工程安全設計及整體工程統合管理辦法》 as the script. -/
theorem parse_N0060088 : law_N0060088.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《外國人從事就業服務法第四十六條第一項第八款至第十款工作資格及審查標準》 as the script. -/
theorem parse_N0090029 : law_N0090029.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《空氣污染防制法施行細則》 as the script. -/
theorem parse_O0020002 : law_O0020002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((12, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《聚氨基甲酸酯塗布業揮發性有機物空氣污染管制及排放標準》 as the script. -/
theorem parse_O0020071 : law_O0020071.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[3, 0, 0, 0, 2, 2, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《淘汰老舊機車補助辦法》 as the script. -/
theorem parse_O0020130 : law_O0020130.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《自願性產品碳足跡核定標示及管理辦法》 as the script. -/
theorem parse_O0020142 : law_O0020142.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 2, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《鼓勵公民營機構興建營運垃圾焚化廠作業辦法》 as the script. -/
theorem parse_O0050022 : law_O0050022.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《廢容器回收貯存清除處理方法及設施標準》 as the script. -/
theorem parse_O0050054 : law_O0050054.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公害糾紛處理收費辦法》 as the script. -/
theorem parse_O0080003 : law_O0080003.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((12, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《有線廣播電視系統經營者營運計畫變更申請許可或報請備查辦法》 as the script. -/
theorem parse_P0050051 : law_P0050051.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《臺灣地區與大陸地區人民關係條例施行細則》 as the script. -/
theorem parse_Q0010002 : law_Q0010002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((31, 0), false, [[0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《對香港澳門投資或技術合作審核處理辦法》 as the script. -/
theorem parse_Q0040014 : law_Q0040014.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((10, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《專門職業及技術人員普通考試不動產經紀人考試規則》 as the script. -/
theorem parse_R0040050 : law_R0040050.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[1, 4], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《專門職業及技術人員普通考試地政士考試規則》 as the script. -/
theorem parse_R0040062 : law_R0040062.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[1, 4], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通事業人員任用條例》 as the script. -/
theorem parse_S0020009 : law_S0020009.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((13, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《警佐警察人員晉升警正官等訓練辦法》 as the script. -/
theorem parse_S0020041 : law_S0020041.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((19, 0), false, [[], [0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行政、教育、公營事業人員相互轉任採計年資提敘官職等級辦法》 as the script. -/
theorem parse_S0030005 : law_S0030005.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0, 0, 0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公教人員保險法》 as the script. -/
theorem parse_S0070001 : law_S0070001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((21, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《軍事學校聘任教職員退休辦法》 as the script. -/
theorem parse_S0080017 : law_S0080017.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]]), ((2, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《經濟部能源委員會現職人員轉任經濟部能源局比照改任官職等級及退撫事項辦法》 as the script. -/
theorem parse_S0080023 : law_S0080023.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[], [0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公務人員退休資遣撫卹法施行細則》 as the script. -/
theorem parse_S0080035 : law_S0080035.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[], []]), ((11, 0), false, [[]]), ((13, 0), false, [[]]), ((33, 0), false, [[], [], [], [], [], [], []]), ((50, 0), false, [[0, 0, 0, 0, 0]]), ((52, 0), false, [[], [], [], []]), ((100, 0), false, [[0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0], []]), ((108, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公務人員考試及格人員分發辦法》 as the script. -/
theorem parse_S0100002 : law_S0100002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《會計法》 as the script. -/
theorem parse_T0030001 : law_T0030001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((29, 0), false, [[]])] := by decide +kernel

/-- 立法院組織法 第 33-2 條：《公務人員退休法》已廢止 -/
theorem f_8edfcb82e6 : proved .repealedLaw [(law_S0080001, .item 4 0 1 2)] = true := by decide +kernel

/-- 國民大會同意權行使法 第 2 條：《中華民國憲法增修條文》沒有第 14 條 -/
theorem f_44f8fe3aeb : proved .noArticle [(law_A0000002, .art 14 0 false)] = true := by decide +kernel

/-- 證人保護法 第 2 條：《槍砲彈藥刀械管制條例》第 11 條已刪除 -/
theorem f_639febfb9b : proved .deletedArticle [(law_D0080047, .art 11 0 false)] = true := by decide +kernel

/-- 證人保護法 第 2 條：《公職人員選舉罷免法》沒有第 90-1 條 -/
theorem f_c4ce2f0d27 : proved .noArticle [(law_D0020010, .para 90 1 1)] = true := by decide +kernel

/-- 證人保護法 第 2 條：《組織犯罪防制條例》第 3 條只有 5 項，沒有第 7 項 -/
theorem f_f40b895235 : proved .noParagraph [(law_C0000013, .para 3 0 7)] = true := by decide +kernel

/-- 中華民國刑法施行法 第 5 條：《中華民國刑法》第 63 條只有 1 項，沒有第 2 項 -/
theorem f_f5ac7ef5b8 : proved .noParagraph [(law_C0000001, .para 63 0 2)] = true := by decide +kernel

/-- 中華民國六十年罪犯減刑條例 第 2 條：《中華民國刑法》第 223 條已刪除 -/
theorem f_36a8affb73 : proved .deletedArticle [(law_C0000001, .art 223 0 false)] = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_33b413c095 : proved .repealedLaw [(law_C0000005, .para 2 0 1)] = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 4 條：《懲治叛亂條例》已廢止 -/
theorem f_a29117a08a : proved .repealedLaw [(law_C0000010, .art 7 0 true)] = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_5f2f879536 : proved .repealedLaw [(law_C0000005, .art 3 0 true)] = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 3 條：《懲治叛亂條例》已廢止 -/
theorem f_2ceda62d94 : proved .repealedLaw [(law_C0000010, .para 2 0 1)] = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 4 條：《懲治叛亂條例》已廢止 -/
theorem f_cb728e0c22 : proved .repealedLaw [(law_C0000010, .art 2 0 true)] = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_c561144c73 : proved .repealedLaw [(law_C0000005, .para 2 0 3)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_2bb0be4133 : proved .repealedLaw [(law_C0000005, .art 2 0 false)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_78bdfd308b : proved .repealedLaw [(law_C0000005, .para 3 0 1)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_9f44279347 : proved .repealedLaw [(law_C0000005, .art 5 0 false)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《妨害國家總動員懲罰暫行條例》已廢止 -/
theorem f_448b765295 : proved .repealedLaw [(law_C0000004, .para 5 0 1)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_9100c98d7f : proved .repealedLaw [(law_C0000005, .art 4 0 false)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 4 條：《懲治走私條例》第 8 條已刪除 -/
theorem f_0d4c6f5837 : proved .deletedArticle [(law_C0000006, .art 8 0 false)] = true := by decide +kernel

/-- 中央警察大學組織條例 第 1 條：《內政部組織法》沒有第 8 條 -/
theorem f_e3f28929c7 : proved .noArticle [(law_D0000001, .art 8 0 false)] = true := by decide +kernel

/-- 社會工作師法 第 43 條：前項，但前面沒有 -/
theorem f_cde8ace0d3 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 土地法施行法 第 41 條：《土地法》第 34 條已刪除 -/
theorem f_9e943097e2 : proved .deletedArticle [(law_D0060001, .art 34 0 false)] = true := by decide +kernel

/-- 妨害兵役治罪條例 第 7 條：《妨害兵役治罪條例》第 6 條只有 2 項，沒有第 3 項 -/
theorem f_fcfc1aa914 : proved .noParagraph [(law_F0120002, .para 6 0 3)] = true := by decide +kernel

/-- 關務人員人事條例 第 5 條：《公務人員任用法》第 17 條第 2 項只有 2 款，沒有第 4 款 -/
theorem f_38a6929bec : proved .noItem [(law_S0020001, .item 17 0 2 4)] = true := by decide +kernel

/-- 信用合作社法 第 33 條：《公司法》第 419 條已刪除 -/
theorem f_5a058fad09 : proved .deletedArticle [(law_J0080001, .art 419 0 false)] = true := by decide +kernel

/-- 信用合作社法 第 37 條：《銀行法》第 79 條已刪除 -/
theorem f_f8ca064f0a : proved .deletedArticle [(law_G0380001, .art 79 0 false)] = true := by decide +kernel

/-- 金融控股公司法 第 26 條：《公司法》第 163 條只有 1 項，沒有第 2 項 -/
theorem f_01d9ba4cd4 : proved .noParagraph [(law_J0080001, .para 163 0 2)] = true := by decide +kernel

/-- 行政院金融重建基金設置及管理條例 第 10 條：《金融機構合併法》沒有第 18 條 -/
theorem f_38951e7435 : proved .noArticle [(law_G0380098, .art 18 0 false)] = true := by decide +kernel

/-- 證券交易法 第 28-3 條：《公司法》第 278 條已刪除 -/
theorem f_90db5d6a9f : proved .deletedArticle [(law_J0080001, .para 278 0 1)] = true := by decide +kernel

/-- 去氧核醣核酸採樣條例 第 5 條：《中華民國刑法》第 183 條只有 3 項，沒有第 4 項 -/
theorem f_2493a485a6 : proved .noParagraph [(law_C0000001, .para 183 0 4), (law_D0080186, .para 183 0 4)] = true := by decide +kernel

/-- 保安處分執行法 第 85 條：《違警罰法》已廢止 -/
theorem f_914509d3c5 : proved .repealedLaw [(law_D0080077, .item 54 0 1 11)] = true := by decide +kernel

/-- 經濟部水利署組織條例 第 1 條：《經濟部組織法》沒有第 11 條 -/
theorem f_c1a9e87591 : proved .noArticle [(law_J0000001, .art 11 0 false)] = true := by decide +kernel

/-- 外國人投資條例 第 16 條：《船舶法》第 2 條沒有分款，沒有第 3 款 -/
theorem f_4b9063eeaf : proved .noItem [(law_K0070004, .item 2 0 1 3)] = true := by decide +kernel

/-- 專利審查官資格條例 第 4 條：《技術人員任用條例》已廢止 -/
theorem f_cffcff94cc : proved .repealedLaw [(law_S0020029, .art 5 0 false)] = true := by decide +kernel

/-- 交通部中央氣象局組織條例 第 1 條：《交通部組織法》沒有第 15 條 -/
theorem f_d6a8c113aa : proved .noArticle [(law_K0000001, .art 15 0 false)] = true := by decide +kernel

/-- 交通部基隆港務局港埠工程處組織條例 第 1 條：《交通部基隆港務局組織條例》已廢止 -/
theorem f_f30b8da73f : proved .repealedLaw [(law_K0000063, .art 15 0 false)] = true := by decide +kernel

/-- 交通部基隆港務局臺北港分局組織條例 第 1 條：《交通部基隆港務局組織條例》已廢止 -/
theorem f_ca5c024039 : proved .repealedLaw [(law_K0000063, .art 15 0 false)] = true := by decide +kernel

/-- 交通部高雄港務局棧埠管理處組織條例 第 1 條：《交通部高雄港務局組織條例》已廢止 -/
theorem f_ed650ec125 : proved .repealedLaw [(law_K0000074, .art 15 0 false)] = true := by decide +kernel

/-- 交通部花蓮港務局棧埠管理處組織條例 第 1 條：《交通部花蓮港務局組織條例》已廢止 -/
theorem f_735e565a1f : proved .repealedLaw [(law_K0000079, .art 14 0 false)] = true := by decide +kernel

/-- 職能治療師法 第 37 條：《職能治療師法》第 22 條只有 2 項，沒有第 3 項 -/
theorem f_8ab23abd59 : proved .noParagraph [(law_L0020039, .para 22 0 3)] = true := by decide +kernel

/-- 臺灣地區與大陸地區人民關係條例 第 65 條：《民法》第 1079 條只有 2 項，沒有第 5 項 -/
theorem f_ae8728fd96 : proved .noParagraph [(law_B0000001, .para 1079 0 5)] = true := by decide +kernel

/-- 信託法 第 12 條：《強制執行法》第 18 條只有 2 項，沒有第 3 項 -/
theorem f_09d64d43a3 : proved .noParagraph [(law_B0010004, .para 18 0 3)] = true := by decide +kernel

/-- 法律扶助法 第 34 條：《行政訴訟法》第 241-1 條已刪除 -/
theorem f_40a6a5aa54 : proved .deletedArticle [(law_A0030154, .para 241 1 3)] = true := by decide +kernel

/-- 交通部臺灣鐵路管理局組織條例 第 1 條：《交通部組織法》沒有第 26-1 條 -/
theorem f_6d3d5bc560 : proved .noArticle [(law_K0000001, .art 26 1 false)] = true := by decide +kernel

/-- 中華民國九十六年罪犯減刑條例 第 3 條：《公職人員選舉罷免法》沒有第 87-2 條 -/
theorem f_b65d96de0d : proved .noArticle [(law_D0020010, .para 87 2 1)] = true := by decide +kernel

/-- 中華民國九十六年罪犯減刑條例 第 3 條：《公職人員選舉罷免法》沒有第 90-1 條 -/
theorem f_afaf28a8f9 : proved .noArticle [(law_D0020010, .para 90 1 1)] = true := by decide +kernel

/-- 中華民國九十六年罪犯減刑條例 第 3 條：《公職人員選舉罷免法》沒有第 91-1 條 -/
theorem f_6a55a873ef : proved .noArticle [(law_D0020010, .art 91 1 false)] = true := by decide +kernel

/-- 行政院功能業務與組織調整條例 第 11 條：《公務人員退休法》已廢止 -/
theorem f_424b86a89d : proved .repealedLaw [(law_S0080001, .para 4 0 1)] = true := by decide +kernel

/-- 少年及家事法院組織法 第 27 條：《少年及家事法院組織法》第 2 條第 1 項只有 3 款，沒有第 9 款 -/
theorem f_2d480b0d6a : proved .noItem [(law_A0010100, .item 2 0 1 9)] = true := by decide +kernel

/-- 幼兒教育及照顧法 第 25 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_5aaff359fb : proved .noArticle [(law_H0080067, .item 27 1 1 1)] = true := by decide +kernel

/-- 幼兒教育及照顧法 第 25 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_d88966dbbc : proved .noArticle [(law_H0080067, .item 27 1 1 2)] = true := by decide +kernel

/-- 國營港務股份有限公司設置條例 第 12 條：《公務人員退休法》已廢止 -/
theorem f_f7ef1befde : proved .repealedLaw [(law_S0080001, .art 16 0 false)] = true := by decide +kernel

/-- 公立高級中等以下學校委託私人辦理實驗教育條例 第 5 條：《國民教育法》沒有第 8-2 條 -/
theorem f_8e422f4494 : proved .noArticle [(law_H0070001, .art 8 2 false)] = true := by decide +kernel

/-- 教保服務人員條例 第 14 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_862ff06d18 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 教保服務人員條例 第 14 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_73160d2633 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 教保服務人員條例 第 14 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_9106cb76e2 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 金融科技發展與創新實驗條例 第 26 條：《電子票證發行管理條例》已廢止 -/
theorem f_769b67a30b : proved .repealedLaw [(law_G0380207, .para 30 0 3)] = true := by decide +kernel

/-- 金融科技發展與創新實驗條例 第 26 條：《電子票證發行管理條例》已廢止 -/
theorem f_5b7d089e9b : proved .repealedLaw [(law_G0380207, .para 4 0 1)] = true := by decide +kernel

/-- 國民大會聽取總統國情報告並檢討國是提供建言實施辦法 第 1 條：《中華民國憲法增修條文》第 1 條只有 2 項，沒有第 5 項 -/
theorem f_529b8375c6 : proved .noParagraph [(law_A0000002, .para 1 0 5)] = true := by decide +kernel

/-- 國民大會代表互選議長副議長辦法 第 1 條：《中華民國憲法增修條文》第 1 條只有 2 項，沒有第 8 項 -/
theorem f_327cc38bc6 : proved .noParagraph [(law_A0000002, .para 1 0 8)] = true := by decide +kernel

/-- 國民大會議決總統副總統彈劾案辦法 第 1 條：《中華民國憲法增修條文》第 1 條只有 2 項，沒有第 3 項 -/
theorem f_e891801318 : proved .noParagraph [(law_A0000002, .para 1 0 3)] = true := by decide +kernel

/-- 中央研究院院士選舉辦法 第 5 條：前項，但前面沒有 -/
theorem f_f8d722f6ed : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 各級行政法院法官在職訓練及職前訓練辦法 第 1 條：《行政法院組織法》第 17 條已刪除 -/
theorem f_fe6cf56641 : proved .deletedArticle [(law_A0010055, .para 17 0 3)] = true := by decide +kernel

/-- 公證法施行細則 第 90 條：《公證法》第 107 條只有 1 項，沒有第 2 項 -/
theorem f_419b80e899 : proved .noParagraph [(law_B0010010, .para 107 0 2)] = true := by decide +kernel

/-- 未繼承登記不動產辦理強制執行聯繫辦法 第 14 條：《未繼承登記不動產辦理強制執行聯繫辦法》第 8 條只有 1 項，沒有第 2 項 -/
theorem f_0dd9491438 : proved .noParagraph [(law_B0010024, .para 8 0 2)] = true := by decide +kernel

/-- 公職人員選舉罷免法施行細則 第 22 條：《公職人員選舉罷免法施行細則》第 22 條只有 4 款，沒有第 5 款 -/
theorem f_2ea653f754 : proved .noItem [(law_D0020011, .item 22 0 1 5), (law_D0020011, .item 22 0 1 5)] = true := by decide +kernel

/-- 國籍法施行細則 第 12 條：《國籍法》第 12 條只有 1 項，沒有第 4 項 -/
theorem f_751d9fd356 : proved .noParagraph [(law_D0030001, .item 12 0 4 1)] = true := by decide +kernel

/-- 平均地權條例施行細則 第 53 條：《遺產及贈與稅法》第 57 條已刪除 -/
theorem f_9c8646b005 : proved .deletedArticle [(law_G0340072, .art 57 0 false)] = true := by decide +kernel

/-- 非都市土地使用管制規則 第 31 條：《促進產業升級條例》已廢止 -/
theorem f_49a81215ad : proved .repealedLaw [(law_J0040016, .para 70 2 5)] = true := by decide +kernel

/-- 金門馬祖東沙南沙地區土地歸還或取得所有權登記審查辦法 第 4 條：《金門馬祖東沙南沙地區安全及輔導條例》已廢止 -/
theorem f_dea43e8108 : proved .repealedLaw [(law_F0070011, .art 14 1 false)] = true := by decide +kernel

/-- 農村社區土地重劃條例施行細則 第 30 條：《農村社區土地重劃條例施行細則》第 30 條只有 1 項，沒有第 2 項 -/
theorem f_05ee538b97 : proved .noParagraph [(law_D0060045, .para 30 0 2)] = true := by decide +kernel

/-- 建築技術規則建築設計施工編 第 102 條：前款，但前面沒有 -/
theorem f_b31696abe5 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 建築技術規則建築設計施工編 第 115 條：《建築技術規則建築設計施工編》第 115 條只有 3 款，沒有第 9 款 -/
theorem f_f87c735381 : proved .noItem [(law_D0070115, .item 115 0 1 9), (law_D0070115, .item 115 0 1 9)] = true := by decide +kernel

/-- 建築技術規則建築設計施工編 第 102 條：款的編號是 2、3、4、5、6 -/
theorem f_8e8695a0d9 : proved .itemNumbering [(law_D0070115, .itemLabels 102 0 1)] = true := by decide +kernel

/-- 駐衛警察人員退職補償金發給辦法 第 6 條：《學校教職員撫卹條例》已廢止 -/
theorem f_f348d7379d : proved .repealedLaw [(law_H0150006, .art 9 0 false)] = true := by decide +kernel

/-- 各類場所消防安全設備設置標準 第 17 條：《各類場所消防安全設備設置標準》第 17 條第 1 項第 5 款沒有分目，沒有第 1 目 -/
theorem f_16f2b73488 : proved .noSubitem [(law_D0120029, .sub 17 0 1 5 1), (law_D0120001, .sub 12 0 1 5 1)] = true := by decide +kernel

/-- 國軍退除役官兵輔導委員會所屬事業機構移轉民營從業人員權益補償辦法 第 3 條：《國軍退除役官兵輔導委員會所屬事業機構移轉民營從業人員權益補償辦法》沒有第 17 條 -/
theorem f_6ef5b4453e : proved .noArticle [(law_F0000033, .art 17 0 false)] = true := by decide +kernel

/-- 軍人一次卹金增發基數標準 第 2 條：《軍人撫卹條例》第 18 條沒有分款，沒有第 2 款 -/
theorem f_ff80b09167 : proved .noItem [(law_F0050003, .item 18 0 1 2)] = true := by decide +kernel

/-- 軍人一次卹金增發基數標準 第 6 條：《軍人撫卹條例》第 18 條沒有分款，沒有第 3 款 -/
theorem f_decf7dead5 : proved .noItem [(law_F0050003, .item 18 0 1 3)] = true := by decide +kernel

/-- 各類所得扣繳率標準 第 1 條：《產業創新條例》第 23-1 條只有 12 項，沒有第 13 項 -/
theorem f_6935088c24 : proved .noParagraph [(law_J0040051, .para 23 1 13)] = true := by decide +kernel

/-- 稅務違章案件減免處罰標準 第 14 條：《土地法》第 30 條已刪除 -/
theorem f_73e17e1a9a : proved .deletedArticle [(law_D0060001, .art 30 0 false)] = true := by decide +kernel

/-- 土地稅法施行細則 第 48 條：《遺產及贈與稅法》第 57 條已刪除 -/
theorem f_10a252a363 : proved .deletedArticle [(law_G0340072, .art 57 0 false)] = true := by decide +kernel

/-- 民間機構參與交通建設進口貨物免徵及分期繳納關稅辦法 第 6 條：《關稅法》沒有第 5-1 條 -/
theorem f_1556930d55 : proved .noArticle [(law_G0350001, .para 5 1 3)] = true := by decide +kernel

/-- 外國金融機構與本國金融機構合併概括承受或概括讓與辦法 第 3 條：《金融機構合併法》沒有第 17 條 -/
theorem f_3dbf21b1f7 : proved .noArticle [(law_G0380098, .art 17 0 false)] = true := by decide +kernel

/-- 保險業辦理國外投資管理辦法 第 13-3 條：《保險業辦理國外投資管理辦法》第 13-3 條只有 1 項，沒有第 8 項 -/
theorem f_d895128ddf : proved .noParagraph [(law_G0390020, .para 13 3 8), (law_G0390020, .para 13 1 8)] = true := by decide +kernel

/-- 財團法人保險安定基金組織及管理辦法 第 5 條：《財團法人保險安定基金組織及管理辦法》第 5 條只有 2 項，沒有第 4 項 -/
theorem f_eb1ddc3a36 : proved .noParagraph [(law_G0390054, .para 5 0 4)] = true := by decide +kernel

/-- 九二一地震災區國私有土地交換作業辦法 第 1 條：《九二一震災重建暫行條例》已廢止 -/
theorem f_03fd245c07 : proved .repealedLaw [(law_A0030110, .para 36 0 5)] = true := by decide +kernel

/-- 臺灣省有財產所有權移轉國有及管理機關變更登記作業辦法 第 1 條：《臺灣省政府功能業務與組織調整暫行條例》已廢止 -/
theorem f_fabc6d8e24 : proved .repealedLaw [(law_A0040012, .art 8 0 false)] = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 24 條：《保險公司設立標準》已廢止 -/
theorem f_7a2b239137 : proved .repealedLaw [(law_G0390013, .art 11 0 false)] = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 25 條：《保險業管理辦法》已廢止 -/
theorem f_77522b3936 : proved .repealedLaw [(law_G0390004, .art 9 0 true)] = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 25 條：《保險公司設立標準》已廢止 -/
theorem f_04e2fd477c : proved .repealedLaw [(law_G0390013, .art 2 0 false)] = true := by decide +kernel

/-- 特殊教育學生及幼兒鑑定辦法 第 3 條：《特殊教育法》第 3 條只有 1 項，沒有第 2 項 -/
theorem f_0d54e70a34 : proved .noParagraph [(law_H0080027, .item 3 0 2 1)] = true := by decide +kernel

/-- 九二一地震災區歷史建築修復工程採購辦法 第 1 條：《九二一震災重建暫行條例》已廢止 -/
theorem f_7f3a2d1d85 : proved .repealedLaw [(law_A0030110, .para 29 1 1)] = true := by decide +kernel

/-- 行政執行官甄審及訓練辦法 第 1 條：《法務部行政執行署組織條例》已廢止 -/
theorem f_a70ba2bd46 : proved .repealedLaw [(law_I0000016, .para 14 0 2)] = true := by decide +kernel

/-- 行政執行官甄審及訓練辦法 第 3 條：《法務部行政執行署組織條例》已廢止 -/
theorem f_9978ab4bd1 : proved .repealedLaw [(law_I0000016, .item 14 0 1 2)] = true := by decide +kernel

/-- 仲裁機構組織與調解程序及費用規則 第 27 條：《民事訴訟費用法》已廢止 -/
theorem f_5b42520080 : proved .repealedLaw [(law_B0010003, .art 7 0 true)] = true := by decide +kernel

/-- 少年輔育院學生接見規則 第 1 條：《少年輔育院條例》已廢止 -/
theorem f_7c1ead32b4 : proved .repealedLaw [(law_I0040019, .para 44 0 4)] = true := by decide +kernel

/-- 保安處分累進處遇規程 第 18 條：《竊盜犯贓物犯保安處分條例》已廢止 -/
theorem f_2b1d64d21d : proved .repealedLaw [(law_I0030004, .para 5 0 2)] = true := by decide +kernel

/-- 醫院電腦處理個人資料登記管理辦法 第 12 條：《個人資料保護法施行細則》沒有第 34 條 -/
theorem f_0398ee1bb1 : proved .noArticle [(law_I0050022, .art 34 0 false)] = true := by decide +kernel

/-- 用戶用電設備裝置規則 第 248 條：《用戶用電設備裝置規則》第 248 條只有 3 款，沒有第 5 款 -/
theorem f_78bb03f972 : proved .noItem [(law_J0030018, .item 248 0 1 5), (law_J0030018, .item 248 0 1 5)] = true := by decide +kernel

/-- 用戶用電設備裝置規則 第 712 條：款的編號是 1、2、3、4、6、7 -/
theorem f_081ef9ae8f : proved .itemNumbering [(law_J0030018, .itemLabels 712 0 1)] = true := by decide +kernel

/-- 公營事業移轉民營條例施行細則 第 19 條：《公務人員退休法》已廢止 -/
theorem f_34f905c7ed : proved .repealedLaw [(law_S0080001, .art 13 1 false)] = true := by decide +kernel

/-- 營造業購置自動化設備或技術及防治污染設備或技術適用投資抵減辦法 第 8 條：《促進產業升級條例》已廢止 -/
theorem f_580b546ab3 : proved .repealedLaw [(law_J0040016, .art 15 0 false)] = true := by decide +kernel

/-- 鹽務人事規則 第 68 條：《鹽務人事規則》第 66 條只有 1 項，沒有第 3 項 -/
theorem f_8d944e5cc4 : proved .noParagraph [(law_J0120023, .para 66 0 3)] = true := by decide +kernel

/-- 交通部所屬郵電事業人員退休規則 第 5 條：《交通部所屬郵電事業人員退休規則》第 4-1 條沒有分款，沒有第 1 款 -/
theorem f_66ae537c32 : proved .noItem [(law_K0020009, .item 4 1 1 1), (law_K0020009, .item 4 1 1 1), (law_K0020009, .item 4 1 1 1)] = true := by decide +kernel

/-- 公路修建養護管理規則 第 17 條：前2款，但前面沒有 -/
theorem f_8d82aa8ebb : proved .noPrevious [({}, .prev 2 2)] = true := by decide +kernel

/-- 道路交通安全規則 第 55 條：《道路交通管理處罰條例》第 50 條只有 1 項，沒有第 6 項 -/
theorem f_7b51277132 : proved .noParagraph [(law_K0040012, .item 50 0 6 2), (law_K0040013, .item 50 0 6 2)] = true := by decide +kernel

/-- 汽車貨運營運實施細則 第 1 條：《汽車運輸業管理規則》第 140 條已刪除 -/
theorem f_50b1f836cf : proved .deletedArticle [(law_K0040003, .art 140 0 false), (law_K0040032, .art 140 0 false)] = true := by decide +kernel

/-- 電視增力機變頻機及社區共同天線電視設備設立辦法 第 5 條：《電視增力機變頻機及社區共同天線電視設備設立辦法》第 5 條只有 5 項，沒有第 10 項 -/
theorem f_14649f2f4f : proved .noParagraph [(law_K0060016, .para 5 0 10)] = true := by decide +kernel

/-- 衛星通信業務管理規則 第 42 條：《電波監理業務管理辦法》已廢止 -/
theorem f_23b22cfd25 : proved .repealedLaw [(law_K0060013, .art 20 0 false)] = true := by decide +kernel

/-- 船舶設備規則 第 223 條：《海水污染管理規則》已廢止 -/
theorem f_64933cee3e : proved .repealedLaw [(law_K0080007, .art 37 0 false)] = true := by decide +kernel

/-- 船舶防火構造規則 第 90 條：前項，但前面沒有 -/
theorem f_821a3c520e : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 液化氣體船構造與設備規則 第 77 條：《船舶法》第 3 條只有 14 款，沒有第 35 款 -/
theorem f_001604054f : proved .noItem [(law_K0070004, .sub 3 0 1 35 5), (law_K0070038, .sub 3 0 1 35 5)] = true := by decide +kernel

/-- 民宿管理辦法 第 12 條：《文化資產保存法》第 6 條第 1 項沒有分款，沒有第 5 款 -/
theorem f_1e98856245 : proved .noItem [(law_H0170001, .item 6 0 1 5), (law_K0110001, .item 6 0 1 5), (law_K0110012, .item 6 0 1 5)] = true := by decide +kernel

/-- 藥物樣品贈品管理辦法 第 16 條：《藥物樣品贈品管理辦法》第 16 條第 2 項只有 2 款，沒有第 3 款 -/
theorem f_4e10a8d230 : proved .noItem [(law_L0030005, .item 16 0 2 3), (law_L0030001, .item 2 0 1 3), (law_L0030005, .item 16 0 1 3), (law_L0030005, .item 16 0 2 3)] = true := by decide +kernel

/-- 農業用地興建農舍辦法 第 7 條：《水利法施行細則》第 46 條已刪除 -/
theorem f_bc7c26b808 : proved .deletedArticle [(law_J0110002, .art 46 0 false)] = true := by decide +kernel

/-- 高溫作業勞工作息時間標準 第 3 條：前2項，但前面沒有 -/
theorem f_0f087a0246 : proved .noPrevious [({}, .prev 2 2)] = true := by decide +kernel

/-- 高壓氣體勞工安全規則 第 99 條：《高壓氣體勞工安全規則》第 73 條已刪除 -/
theorem f_75249aac09 : proved .deletedArticle [(law_N0060030, .art 73 0 false), (law_N0060001, .art 73 0 false)] = true := by decide +kernel

/-- 違反廢棄物清理法按日連續處罰執行準則 第 1 條：《廢棄物清理法》第 61 條已刪除 -/
theorem f_6526480072 : proved .deletedArticle [(law_O0050001, .art 61 0 false)] = true := by decide +kernel

/-- 香港澳門居民進入臺灣地區及居留定居許可辦法 第 16 條：《取得華僑身分香港澳門居民聘僱及管理辦法》第 5 條只有 1 項，沒有第 4 項 -/
theorem f_25fac32d80 : proved .noParagraph [(law_N0090008, .para 5 0 4)] = true := by decide +kernel

/-- 香港澳門居民進入臺灣地區及居留定居許可辦法 第 26 條：《香港澳門關係條例》第 5 條只有 1 項，沒有第 4 項 -/
theorem f_cd8e234e39 : proved .noParagraph [(law_Q0010003, .para 5 0 4)] = true := by decide +kernel

/-- 臺灣地區與大陸地區貿易許可辦法 第 9 條：《臺灣地區與大陸地區貿易許可辦法》第 9 條第 1 項只有 2 款，沒有第 13 款 -/
theorem f_ba3ded14cb : proved .noItem [(law_Q0040002, .item 9 0 1 13), (law_Q0010001, .item 7 0 1 13), (law_Q0010001, .item 7 0 1 13), (law_Q0040002, .item 9 0 1 13), (law_Q0040002, .item 9 0 2 13), (law_Q0040002, .item 9 0 3 13)] = true := by decide +kernel

/-- 專門職業及技術人員普通考試地政士考試規則 第 9 條：目的編號是 2、3、4、5 -/
theorem f_4132f6bd93 : proved .itemNumbering [(law_R0040062, .subLabels 9 0 1 2)] = true := by decide +kernel

/-- 交通事業人員員級晉升高員級資位訓練辦法 第 19 條：《交通事業人員員級晉升高員級資位訓練辦法》第 19 條第 2 項只有 3 款，沒有第 7 款 -/
theorem f_bb8f8b45a9 : proved .noItem [(law_S0020040, .item 19 0 2 7), (law_S0020009, .item 13 0 1 7), (law_S0020040, .item 19 0 1 7), (law_S0020040, .item 19 0 2 7), (law_S0020040, .item 19 0 3 7)] = true := by decide +kernel

/-- 警佐警察人員晉升警正官等訓練辦法 第 19 條：《警佐警察人員晉升警正官等訓練辦法》第 19 條第 2 項只有 3 款，沒有第 6 款 -/
theorem f_74b66c75a3 : proved .noItem [(law_S0020041, .item 19 0 2 6), (law_S0020005, .item 13 0 1 6), (law_S0020041, .item 19 0 1 6), (law_S0020041, .item 19 0 2 6), (law_S0020041, .item 19 0 3 6)] = true := by decide +kernel

/-- 公務人員考績法施行細則 第 13 條：《公務人員考績法》第 12 條第 1 項沒有分款，沒有第 1 款 -/
theorem f_5a809f305b : proved .noItem [(law_S0040001, .item 12 0 1 1)] = true := by decide +kernel

/-- 中華電信股份有限公司從業人員退休撫卹及資遣辦法 第 1 條：《中華電信股份有限公司條例》已廢止 -/
theorem f_96062ec072 : proved .repealedLaw [(law_K0000053, .para 11 0 3)] = true := by decide +kernel

/-- 原住民族工作權保障法施行細則 第 9 條：《原住民族工作權保障法施行細則》第 9 條只有 2 款，沒有第 9 款 -/
theorem f_2844a3e53d : proved .noItem [(law_D0130007, .item 9 0 1 9), (law_D0130007, .item 9 0 1 9)] = true := by decide +kernel

/-- 應回收廢棄物責任業者管理辦法 第 1 條：《廢棄物清理法》第 16 條只有 3 項，沒有第 4 項 -/
theorem f_519af04e83 : proved .noParagraph [(law_O0050001, .para 16 0 4)] = true := by decide +kernel

/-- 更生保護會接受政府補助及向外籌募經費管理辦法 第 4 條：《審計機關審核團體私人領受公款補助辦法》已廢止 -/
theorem f_a79ff25908 : proved .repealedLaw [(law_U0010011, .art 5 0 false)] = true := by decide +kernel

/-- 遊艇與動力小船駕駛管理規則 第 33 條：《遊艇與動力小船駕駛管理規則》第 33 條第 1 項只有 4 款，沒有第 5 款 -/
theorem f_06f075fddd : proved .noItem [(law_K0070057, .item 33 0 1 5), (law_K0070042, .item 7 0 1 5), (law_K0070057, .item 33 0 1 5), (law_K0070057, .item 33 0 2 5), (law_K0070057, .item 33 0 3 5)] = true := by decide +kernel

/-- 公私場所固定污染源空氣污染物排放量申報管理辦法 第 9 條：《空氣污染防制法》第 3 條只有 1 項，沒有第 3 項 -/
theorem f_bad96033fd : proved .noParagraph [(law_O0020001, .item 3 0 3 3), (law_O0020066, .item 3 0 3 3)] = true := by decide +kernel

/-- 保險公證人管理規則 第 37 條：《保險法》第 8 條只有 1 項，沒有第 2 項 -/
theorem f_1a58a78112 : proved .noParagraph [(law_G0390002, .para 8 0 2), (law_G0390069, .para 8 0 2)] = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 6 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem f_56662cb602 : proved .repealedLaw [(law_S0080004, .para 8 0 4)] = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 38 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem f_f780cfe3c8 : proved .repealedLaw [(law_S0080004, .para 14 0 2)] = true := by decide +kernel

/-- 兒童及少年福利與權益保障法施行細則 第 22 條：前項，但前面沒有 -/
theorem f_a448db9789 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 營利事業投資電影片製作業製作國產電影片投資抵減辦法 第 1 條：《電影法》沒有第 39-1 條 -/
theorem f_34c1d75b5e : proved .noArticle [(law_P0040002, .art 39 1 false)] = true := by decide +kernel

/-- 營利事業投資電影片製作業製作國產電影片投資抵減辦法 第 5 條：《電影法》沒有第 39-1 條 -/
theorem f_358ce3e9b3 : proved .noArticle [(law_P0040002, .art 39 1 false)] = true := by decide +kernel

/-- 專門職業及技術人員普通考試記帳士考試規則 第 6 條：目的編號是 2、3、4、5 -/
theorem f_661850d96b : proved .itemNumbering [(law_R0040053, .subLabels 6 0 1 2)] = true := by decide +kernel

/-- 冷凍空調業製造或安裝之經歷或能力及專任技術士與技師之資歷認定辦法 第 1 條：《冷凍空調業管理條例》第 9 條只有 1 項，沒有第 2 項 -/
theorem f_2b48140915 : proved .noParagraph [(law_J0030079, .para 9 0 2)] = true := by decide +kernel

/-- 醫療機構電子病歷製作及管理辦法 第 9 條：《醫療機構電子病歷製作及管理辦法》第 9 條只有 1 項，沒有第 3 項 -/
theorem f_77b97cbb70 : proved .noParagraph [(law_L0020121, .para 9 0 3), (law_L0020021, .para 6 0 3)] = true := by decide +kernel

/-- 專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則 第 6 條：《專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則》第 6 條第 1 項沒有分款，沒有第 1 款 -/
theorem f_d22862c204 : proved .noItem [(law_R0040065, .item 6 0 1 1), (law_R0040065, .item 6 0 1 1), (law_R0040065, .item 6 0 2 1), (law_R0040065, .item 6 0 3 1)] = true := by decide +kernel

/-- 交通部臺灣鐵路管理局綜合調度所辦事細則 第 5 條：款的編號是 1、2、3、4、5、6、8、9、10、11 -/
theorem f_cb08b3ddf9 : proved .itemNumbering [(law_K0010074, .itemLabels 5 0 1)] = true := by decide +kernel

/-- 所得基本稅額條例施行細則 第 5 條：《所得基本稅額條例施行細則》第 5 條第 8 項只有 3 款，沒有第 10 款 -/
theorem f_8f9fe9841e : proved .noItem [(law_G0340116, .item 5 0 8 10), (law_G0340116, .item 5 0 1 10), (law_G0340116, .item 5 0 2 10), (law_G0340116, .item 5 0 3 10), (law_G0340116, .item 5 0 4 10), (law_G0340116, .item 5 0 5 10), (law_G0340116, .item 5 0 6 10), (law_G0340116, .item 5 0 7 10), (law_G0340116, .item 5 0 8 10), (law_G0340116, .item 5 0 9 10), (law_G0340116, .item 5 0 10 10), (law_G0340116, .item 5 0 11 10), (law_G0340116, .item 5 0 12 10)] = true := by decide +kernel

/-- 水污染防治措施及檢測申報管理辦法 第 49-6 條：《水污染防治措施及檢測申報管理辦法》第 49-6 條第 1 項只有 4 款，沒有第 5 款 -/
theorem f_c21d9e63e3 : proved .noItem [(law_O0040054, .item 49 6 1 5), (law_O0040054, .item 49 6 1 5), (law_O0040054, .item 49 6 2 5)] = true := by decide +kernel

/-- 健康食品查驗委託辦法 第 16 條：前項，但前面沒有 -/
theorem f_2a545e1882 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 警正警察人員晉升警監官等訓練辦法 第 19 條：《警正警察人員晉升警監官等訓練辦法》第 19 條第 2 項只有 3 款，沒有第 5 款 -/
theorem f_875fc6cc1c : proved .noItem [(law_S0020056, .item 19 0 2 5), (law_S0020005, .item 13 0 1 5), (law_S0020056, .item 19 0 1 5), (law_S0020056, .item 19 0 2 5), (law_S0020056, .item 19 0 3 5)] = true := by decide +kernel

/-- 地籍清理條例施行細則 第 36 條：《地籍清理條例》第 33 條沒有分款，沒有第 6 款 -/
theorem f_346677842f : proved .noItem [(law_D0060089, .item 33 0 1 6), (law_D0060107, .item 33 0 1 6)] = true := by decide +kernel

/-- 國民年金保險基金委託經營辦法 第 2 條：《國民年金保險基金管理運用及監督辦法》第 6 條只有 2 項，沒有第 3 項 -/
theorem f_c04fb546c8 : proved .noParagraph [(law_D0050164, .para 6 0 3)] = true := by decide +kernel

/-- 境外結構型商品管理規則 第 12 條：《銀行內部控制及稽核制度實施辦法》已廢止 -/
theorem f_0cb3377fbf : proved .repealedLaw [(law_G0380123, .art 20 0 false)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 1 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_1d28d7f234 : proved .repealedLaw [(law_A0030237, .para 20 0 7)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_a00291949c : proved .repealedLaw [(law_A0030237, .para 20 0 2)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_2decb3f9bf : proved .repealedLaw [(law_A0030237, .para 20 0 5)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_2decb3f9bf_2 : proved .repealedLaw [(law_A0030237, .para 20 0 5)] = true := by decide +kernel

/-- 金融機構承受災區放款擔保品全部毀損或滅失補助辦法 第 1 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_99f47b8810 : proved .repealedLaw [(law_A0030237, .para 18 0 2)] = true := by decide +kernel

/-- 金融機構承受災區放款擔保品全部毀損或滅失補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_3d2534e56b : proved .repealedLaw [(law_A0030237, .art 18 0 false)] = true := by decide +kernel

/-- 礦災受災地區交通搶通或公共設施重建簡化行政程序辦法 第 6 條：《道路交通安全規則》第 83 條第 2 項沒有分款，沒有第 1 款 -/
theorem f_7e92d1bdcc : proved .noItem [(law_K0040013, .item 83 0 2 1)] = true := by decide +kernel

/-- 再生能源發電設備設置管理辦法 第 16 條：《再生能源發電設備設置管理辦法》第 16 條第 3 項只有 2 款，沒有第 7 款 -/
theorem f_0d03ca9d1c : proved .noItem [(law_J0130041, .item 16 0 3 7), (law_J0130032, .item 13 0 1 7), (law_J0130041, .item 16 0 1 7), (law_J0130041, .item 16 0 2 7), (law_J0130041, .item 16 0 3 7), (law_J0130041, .item 16 0 4 7), (law_J0130041, .item 16 0 5 7), (law_J0130041, .item 16 0 6 7)] = true := by decide +kernel

/-- 興辦工業人使用毗連非都市土地擴展計畫申請審查辦法 第 5 條：《水利法施行細則》第 46 條已刪除 -/
theorem f_03aa37a4d6 : proved .deletedArticle [(law_J0110002, .para 46 0 1)] = true := by decide +kernel

/-- 興辦工業人使用毗連非都市土地擴展計畫申請審查辦法 第 10 條：《水利法施行細則》第 46 條已刪除 -/
theorem f_93a30f821c : proved .deletedArticle [(law_J0110002, .para 46 0 1)] = true := by decide +kernel

/-- 人體生物資料庫審查費收費標準 第 1 條：《人體生物資料庫審查費收費標準》沒有第 10 條 -/
theorem f_84d7ca3040 : proved .noArticle [(law_L0020174, .art 10 0 false)] = true := by decide +kernel

/-- 行政院功能業務與組織調整暫行條例施行期間各機關依組織法規聘任人員權益保障處理辦法 第 4 條：《公務人員退休法》已廢止 -/
theorem f_270b91e807 : proved .repealedLaw [(law_S0080001, .item 4 0 1 2)] = true := by decide +kernel

/-- 國家安全會議處務規程 第 19 條：前項，但前面沒有 -/
theorem f_79fd84e8de : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 金門馬祖地區原土地所有權人申請返還土地實施辦法 第 3 條：《金門馬祖東沙南沙地區安全及輔導條例》已廢止 -/
theorem f_883d79da22 : proved .repealedLaw [(law_F0070011, .art 14 1 false)] = true := by decide +kernel

/-- 各級法院法官自律實施辦法 第 3 條：《各級法院法官自律實施辦法》第 2-1 條只有 2 項，沒有第 3 項 -/
theorem f_9b022e58bf : proved .noParagraph [(law_A0030249, .para 2 1 3), (law_A0030249, .para 2 1 3)] = true := by decide +kernel

/-- 法院庭長遴任辦法 第 11 條：《法官法》第 8 條第 1 項沒有分款，沒有第 3 款 -/
theorem f_30f620537c : proved .noItem [(law_A0030243, .item 8 0 1 3), (law_A0030260, .item 8 0 1 3)] = true := by decide +kernel

/-- 消防機具器材及設備登錄機構規費收費標準 第 2 條：《消防機具器材及設備登錄機構規費收費標準》沒有第 8 條 -/
theorem f_c7cad68c0c : proved .noArticle [(law_D0120052, .para 8 0 1)] = true := by decide +kernel

/-- 辦理政策性農業專案貸款辦法 第 7 條：《辦理政策性農業專案貸款辦法》第 7 條第 4 項只有 3 款，沒有第 4 款 -/
theorem f_6126ad93b8 : proved .noItem [(law_M0070066, .sub 7 0 4 4 1)] = true := by decide +kernel

/-- 專科以上學校兼任教師聘任辦法 第 8 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_820e763a72 : proved .noArticle [(law_H0080067, .item 27 1 1 1)] = true := by decide +kernel

/-- 專科以上學校兼任教師聘任辦法 第 8 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_a1c86e49bd : proved .noArticle [(law_H0080067, .item 27 1 1 2)] = true := by decide +kernel

/-- 專科以上學校兼任教師聘任辦法 第 8 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_6e03d3a2e6_2 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 法官退養金給與辦法 第 3 條：《法官法施行細則》第 32 條第 1 項沒有分款，沒有第 5 款 -/
theorem f_6d2f229753 : proved .noItem [(law_A0030268, .item 32 0 1 5)] = true := by decide +kernel

/-- 緩起訴處分金與認罪協商金補助款收支運用及監督管理辦法 第 4 條：《刑事訴訟法》第 29 條只有 1 項，沒有第 3 項 -/
theorem f_7365756b2d : proved .noParagraph [(law_C0010001, .para 29 0 3), (law_I0030046, .para 29 0 3)] = true := by decide +kernel

/-- 藥品回收處理辦法 第 2 條：《藥事法》第 80 條第 1 項只有 6 款，沒有第 7 款 -/
theorem f_0e33cdf6bd : proved .noItem [(law_L0030001, .item 80 0 1 7)] = true := by decide +kernel

/-- 藥品回收處理辦法 第 5 條：《藥事法》第 80 條第 1 項只有 6 款，沒有第 7 款 -/
theorem f_d85f43477e : proved .noItem [(law_L0030001, .item 80 0 1 7)] = true := by decide +kernel

/-- 專科以上學校遴聘業界專家協同教學實施辦法 第 6 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_ac3ea6d405 : proved .noArticle [(law_H0080067, .item 27 1 1 1)] = true := by decide +kernel

/-- 專科以上學校遴聘業界專家協同教學實施辦法 第 6 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_4b976b2ffe : proved .noArticle [(law_H0080067, .item 27 1 1 2)] = true := by decide +kernel

/-- 專科以上學校遴聘業界專家協同教學實施辦法 第 6 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_f04006497f_2 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 高級中等學校遴聘業界專家協同教學實施辦法 第 7 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_7a2ea72e86 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 高級中等學校遴聘業界專家協同教學實施辦法 第 7 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_d6e5c42709 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 高級中等學校遴聘業界專家協同教學實施辦法 第 7 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_41365e2af3 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 購買新小型汽機車及中古汽機車報廢或出口換購新車減徵退還新車貨物稅辦法 第 2 條：《購買新小型汽機車及中古汽機車報廢或出口換購新車減徵退還新車貨物稅辦法》第 2 條只有 2 項，沒有第 3 項 -/
theorem f_8773dd1d30 : proved .noParagraph [(law_G0340140, .para 2 0 3)] = true := by decide +kernel

/-- 購買新小型汽機車及中古汽機車報廢或出口換購新車減徵退還新車貨物稅辦法 第 4 條：《購買新小型汽機車及中古汽機車報廢或出口換購新車減徵退還新車貨物稅辦法》第 4 條只有 4 項，沒有第 5 項 -/
theorem f_a539aea029 : proved .noParagraph [(law_G0340140, .para 4 0 5)] = true := by decide +kernel

/-- 有線廣播電視營運計畫評鑑辦法 第 9 條：前項，但前面沒有 -/
theorem f_69aa48cd09 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 學校辦理藝術家及專業藝術團體駐校實施辦法 第 11 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_a74c38686b : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 學校辦理藝術家及專業藝術團體駐校實施辦法 第 11 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_f93088c4df : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 學校辦理藝術家及專業藝術團體駐校實施辦法 第 11 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_dc3a075261 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 長期照顧服務機構設立許可及管理辦法 第 7 條：《長期照顧服務機構設立許可及管理辦法》第 6-1 條只有 1 項，沒有第 2 項 -/
theorem f_873ad517f7 : proved .noParagraph [(law_L0070044, .para 6 1 2), (law_L0070044, .para 6 1 2)] = true := by decide +kernel

/-- 農業金融機構防制洗錢辦法 第 4 條：《資恐防制法》第 6 條第 1 項只有 3 款，沒有第 4 款 -/
theorem f_1e22c44d54 : proved .noItem [(law_I0030047, .item 6 0 1 4)] = true := by decide +kernel

/-- 就業金卡與就業 PASS 卡及創業家簽證規費收費標準 第 4 條：《就業金卡與就業 PASS 卡及創業家簽證規費收費標準》第 4 條第 3 項第 2 款沒有分目，沒有第 1 目 -/
theorem f_f3bf6746a9 : proved .noSubitem [(law_D0080205, .sub 4 0 3 2 1)] = true := by decide +kernel

/-- 公務人員退休資遣撫卹法施行細則 第 108 條：《公務人員退休資遣撫卹法施行細則》第 108 條沒有分款，沒有第 2 款 -/
theorem f_a195be0e8d : proved .noItem [(law_S0080035, .item 108 0 1 2), (law_S0080035, .item 108 0 1 2)] = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 108 條：《公立學校教職員退休資遣撫卹條例施行細則》第 108 條沒有分款，沒有第 2 款 -/
theorem f_bd0b60e24a : proved .noItem [(law_H0150051, .item 108 0 1 2), (law_H0150051, .item 108 0 1 2)] = true := by decide +kernel

/-- 特定體育團體建立運動教練資格檢定及管理辦法 第 4 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_9a2b428e1a : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 特定體育團體建立運動教練資格檢定及管理辦法 第 4-1 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_94df8a6375 : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 特定體育團體建立運動教練資格檢定及管理辦法 第 13 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_9725857f18 : proved .noArticle [(law_H0080067, .para 27 1 3)] = true := by decide +kernel

/-- 偏遠地區學校專案聘任教師甄選聘任辦法 第 14-3 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_42a6f8b669 : proved .noArticle [(law_H0080067, .item 27 1 1 1)] = true := by decide +kernel

/-- 偏遠地區學校專案聘任教師甄選聘任辦法 第 14-3 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_5f67328f24 : proved .noArticle [(law_H0080067, .item 27 1 1 2)] = true := by decide +kernel

/-- 偏遠地區學校專案聘任教師甄選聘任辦法 第 14-3 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_7dd95cbf24_2 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 交通部所管特定非公務機關資通安全管理作業辦法 第 1 條：《資通安全管理法》第 16 條只有 3 項，沒有第 6 項 -/
theorem f_4b889df048 : proved .noParagraph [(law_A0030297, .para 16 0 6)] = true := by decide +kernel

/-- 國家通訊傳播委員會所管特定非公務機關資通安全管理作業辦法 第 1 條：《資通安全管理法》第 16 條只有 3 項，沒有第 6 項 -/
theorem f_f6bb26e321 : proved .noParagraph [(law_A0030297, .para 16 0 6)] = true := by decide +kernel

/-- 自願性休漁獎勵辦法 第 8 條：《漁業動力用油優惠油價標準》第 13 條只有 2 項，沒有第 3 項 -/
theorem f_f7d6abb8f4 : proved .noParagraph [(law_J0120035, .para 13 0 3)] = true := by decide +kernel

/-- 無人載具科技創新實驗計畫牌照核發辦法 第 7 條：《無人載具科技創新實驗條例》第 5 條第 1 項沒有分款，沒有第 19 款 -/
theorem f_6075e9c1d5 : proved .noItem [(law_J0030147, .item 5 0 1 19)] = true := by decide +kernel

/-- 經濟部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_934e7375d8 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 行政院農業委員會對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_4a5ed0ff29 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 客家委員會對受嚴重特殊傳染性肺炎影響發生營運困難產業振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_c43469f193 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_adf6a9ec59 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 23 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_e854b96782 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 25-3 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_20200c0b4e : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 29-1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_5b74d76525 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 特定工廠登記辦法 第 18 條：《特定工廠登記辦法》第 18 條只有 6 項，沒有第 27 項 -/
theorem f_ae84afefe7 : proved .noParagraph [(law_J0030152, .para 18 0 27)] = true := by decide +kernel

/-- 勞動部對受嚴重特殊傳染性肺炎影響勞工紓困辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_d519c4587d : proved .repealedLaw [(law_L0050039, .para 9 0 3)] = true := by decide +kernel

/-- 財政部對受嚴重特殊傳染性肺炎影響發生營運困難公益彩券經銷商紓困辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_384705cdb2 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 電信事業資通安全管理辦法 第 6 條：《資通安全管理法》第 18 條只有 3 項，沒有第 4 項 -/
theorem f_e71e826478 : proved .noParagraph [(law_A0030297, .para 18 0 4)] = true := by decide +kernel

/-- 專營電子支付機構負責人資格條件兼職限制及其他應遵行事項準則 第 4 條：《專營電子支付機構負責人資格條件兼職限制及其他應遵行事項準則》第 3 條只有 1 項，沒有第 4 項 -/
theorem f_74b49215a8 : proved .noParagraph [(law_G0380270, .para 3 0 4), (law_G0380270, .para 3 0 4)] = true := by decide +kernel

/-- 承租公有或國營事業土地種植中藥藥用植物獎勵及租賃期限保障辦法 第 14 條：《承租公有或國營事業土地種植中藥藥用植物獎勵及租賃期限保障辦法》第 14 條只有 4 款，沒有第 6 款 -/
theorem f_5b6eda128d : proved .noItem [(law_L0030134, .item 14 0 1 6), (law_L0000097, .item 8 0 1 6), (law_L0030134, .item 14 0 1 6)] = true := by decide +kernel

/-- 國家食農教育傑出貢獻獎獎勵辦法 第 5 條：款的編號是 1、2、2 -/
theorem f_c0e00167d5 : proved .itemNumbering [(law_M0090040, .itemLabels 5 0 1)] = true := by decide +kernel

/-- 數位發展部協助產業創新活動補助獎勵及輔導辦法 第 5 條：《數位發展部協助產業創新活動補助獎勵及輔導辦法》第 5 條只有 3 款，沒有第 5 款 -/
theorem f_655850abac : proved .noItem [(law_J0030155, .item 5 0 1 5), (law_J0040051, .item 3 0 1 5), (law_J0030155, .item 5 0 1 5)] = true := by decide +kernel

/-- 財團法人威權統治時期國家不法行為被害者權利回復基金會調查程序辦法 第 7 條：前2項，但前面沒有 -/
theorem f_042a704e60 : proved .noPrevious [({}, .prev 2 2)] = true := by decide +kernel

/-- 文化部執行疫後振興藝文產業及藝文消費措施辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_ea321ea376 : proved .repealedLaw [(law_A0030343, .art 4 0 false)] = true := by decide +kernel

/-- 經濟部推動產業及中小企業升級轉型辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_d55a6ce4ba : proved .repealedLaw [(law_A0030343, .para 4 0 1)] = true := by decide +kernel

/-- 衛生福利部因應疫後補助國民年金保險費辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_ab684009a2 : proved .repealedLaw [(law_A0030343, .para 4 0 1)] = true := by decide +kernel

/-- 教育部疫後就學貸款補助辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_f6550cd22a : proved .repealedLaw [(law_A0030343, .para 4 0 1)] = true := by decide +kernel

/-- 交通部促進公共運輸使用補助辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_06c2e90c2b : proved .repealedLaw [(law_A0030343, .para 4 0 1)] = true := by decide +kernel

/-- 內政部對中產以下自用住宅貸款戶支持辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_c7d5a0f73f : proved .repealedLaw [(law_A0030343, .item 3 0 1 2)] = true := by decide +kernel

/-- 長期照顧特約管理辦法 第 25 條：《長期照顧服務人員訓練認證繼續教育及登錄辦法》沒有第 19-1 條 -/
theorem f_b77da3a43d : proved .noArticle [(law_L0070045, .para 19 1 1)] = true := by decide +kernel

/-- 軍人違紀罰款分期繳納辦法 第 2 條：《災害防救法》第 2 條只有 1 項，沒有第 2 項 -/
theorem f_3e31fca925 : proved .noParagraph [(law_D0120014, .item 2 0 2 1)] = true := by decide +kernel

/-- 再生醫療製劑查驗登記及許可審查準則 第 3 條：《再生醫療製劑查驗登記及許可審查準則》第 3 條只有 1 項，沒有第 6 項 -/
theorem f_5add60ca41 : proved .noParagraph [(law_L0030147, .para 3 0 6)] = true := by decide +kernel

/-- 殯葬管理條例 第 2 條：「公墓」的定義用到「樹葬」，「樹葬」的定義又用到「公墓」 -/
theorem c_3a7f760624 : circular (law_D0020040.defs [(2, 0)]) zh!"公墓" zh!"樹葬" = true := by decide +kernel

/-- 災害防救法 第 2 條：「災害防救業務計畫」的定義用到「災害防救計畫」，「災害防救計畫」的定義又用到「災害防救業務計畫」 -/
theorem c_ca8f281ded : circular (law_D0120014.defs [(2, 0)]) zh!"災害防救業務計畫" zh!"災害防救計畫" = true := by decide +kernel

/-- 電業法 第 2 條：「輸配電業」的定義用到「轉供」，「轉供」的定義又用到「輸配電業」 -/
theorem c_27232759ee : circular (law_J0030011.defs [(2, 0)]) zh!"輸配電業" zh!"轉供" = true := by decide +kernel

/-- 船舶法 第 3 條：「船舶」的定義用到「貨船」，「貨船」的定義又用到「船舶」 -/
theorem c_35f2971fa7 : circular (law_K0070004.defs [(3, 0)]) zh!"船舶" zh!"貨船" = true := by decide +kernel

/-- 船舶法 第 3 條：「小船」的定義用到「船舶」，「船舶」的定義又用到「小船」 -/
theorem c_b3b00ead9c : circular (law_K0070004.defs [(3, 0)]) zh!"小船" zh!"船舶" = true := by decide +kernel

/-- 漁港法 第 3 條：「漁港區域」的定義用到「漁港設施」，「漁港設施」的定義又用到「漁港區域」 -/
theorem c_d2cf8f4fe2 : circular (law_M0050010.defs [(3, 0)]) zh!"漁港區域" zh!"漁港設施" = true := by decide +kernel

/-- 勞動基準法 第 2 條：「要派單位」的定義用到「要派契約」，「要派契約」的定義又用到「要派單位」 -/
theorem c_f97e527016 : circular (law_N0030001.defs [(2, 0)]) zh!"要派單位" zh!"要派契約" = true := by decide +kernel

/-- 資源循環推動法 第 3 條：「再使用」的定義用到「再生資源」，「再生資源」的定義又用到「再使用」 -/
theorem c_dc66ff18f7 : circular (law_O0050049.defs [(3, 0)]) zh!"再使用" zh!"再生資源" = true := by decide +kernel

/-- 公務人員俸給法 第 2 條：「俸級」的定義用到「年功俸」，「年功俸」的定義又用到「俸級」 -/
theorem c_30f7a64749 : circular (law_S0030001.defs [(2, 0)]) zh!"俸級" zh!"年功俸" = true := by decide +kernel

/-- 金融資產證券化條例 第 4 條：「受益證券」的定義用到「證券化」，「證券化」的定義又用到「受益證券」 -/
theorem c_787452e816 : circular (law_G0380122.defs [(4, 0)]) zh!"受益證券" zh!"證券化" = true := by decide +kernel

/-- 不動產證券化條例 第 4 條：「受益證券」的定義用到「受託機構」，「受託機構」的定義又用到「受益證券」 -/
theorem c_3f57a6320b : circular (law_G0380169.defs [(4, 0)]) zh!"受益證券" zh!"受託機構" = true := by decide +kernel

/-- 政治獻金法 第 2 條：「人民團體」的定義用到「政治團體」，「政治團體」的定義又用到「人民團體」 -/
theorem c_d9e733223b : circular (law_D0020049.defs [(2, 0)]) zh!"人民團體" zh!"政治團體" = true := by decide +kernel

/-- 祭祀公業條例 第 3 條：「派下員」的定義用到「派下權」，「派下權」的定義又用到「派下員」 -/
theorem c_2bce93f5c6 : circular (law_D0020063.defs [(3, 0)]) zh!"派下員" zh!"派下權" = true := by decide +kernel

/-- 高級中等學校建教合作實施及建教生權益保障法 第 3 條：「建教合作機構」的定義用到「建教生」，「建教生」的定義又用到「建教合作機構」 -/
theorem c_035ec9fb1c : circular (law_H0060042.defs [(3, 0)]) zh!"建教合作機構" zh!"建教生" = true := by decide +kernel

/-- 外國專業人才延攬及僱用法 第 4 條：「外國專業人才」的定義用到「專業工作」，「專業工作」的定義又用到「外國專業人才」 -/
theorem c_1baae363fc : circular (law_A0030295.defs [(4, 0)]) zh!"外國專業人才" zh!"專業工作" = true := by decide +kernel

/-- 太空發展法 第 3 條：「太空活動」的定義用到「發射載具」，「發射載具」的定義又用到「太空活動」 -/
theorem c_96f125f69e : circular (law_H0160078.defs [(3, 0)]) zh!"太空活動" zh!"發射載具" = true := by decide +kernel

/-- 外送員權益保障及外送平臺管理法 第 3 條：「外送員」的定義用到「外送服務」，「外送服務」的定義又用到「外送員」 -/
theorem c_416a639017 : circular (law_N0020024.defs [(3, 0)]) zh!"外送員" zh!"外送服務" = true := by decide +kernel

/-- 在中華民國專屬經濟海域或大陸礁層建造使用改變拆除人工島嶼設施或結構許可辦法 第 3 條：「人工島嶼」的定義用到「建造」，「建造」的定義又用到「人工島嶼」 -/
theorem c_4fff06da56 : circular (law_A0030122.defs [(3, 0)]) zh!"人工島嶼" zh!"建造" = true := by decide +kernel

/-- 在中華民國專屬經濟海域或大陸礁層建造使用改變拆除人工島嶼設施或結構許可辦法 第 3 條：「使用」的定義用到「設施」，「設施」的定義又用到「使用」 -/
theorem c_800f460d72 : circular (law_A0030122.defs [(3, 0)]) zh!"使用" zh!"設施" = true := by decide +kernel

/-- 關務人員職期調任互調或輪調辦法 第 2 條：「互調」的定義用到「調動」，「調動」的定義又用到「互調」 -/
theorem c_174d4f4929 : circular (law_G0350040.defs [(2, 0)]) zh!"互調" zh!"調動" = true := by decide +kernel

/-- 外國發行人募集與發行有價證券處理準則 第 3 條：「存託機構」的定義用到「臺灣存託憑證」，「臺灣存託憑證」的定義又用到「存託機構」 -/
theorem c_6193b1e674 : circular (law_G0400029.defs [(3, 0)]) zh!"存託機構" zh!"臺灣存託憑證" = true := by decide +kernel

/-- 輸配電設備裝置規則 第 7 條：「被覆」的定義用到「電纜」，「電纜」的定義又用到「被覆」 -/
theorem c_3f2aa9220e : circular (law_J0030019.defs [(7, 0)]) zh!"被覆" zh!"電纜" = true := by decide +kernel

/-- 輸配電設備裝置規則 第 7 條：「車道」的定義用到「道路」，「道路」的定義又用到「車道」 -/
theorem c_c810105a39 : circular (law_J0030019.defs [(7, 0)]) zh!"車道" zh!"道路" = true := by decide +kernel

/-- 業餘無線電管理辦法 第 3 條：「外接射頻功率放大器」的定義用到「發射機」，「發射機」的定義又用到「外接射頻功率放大器」 -/
theorem c_a16e9dc185 : circular (law_K0060032.defs [(3, 0)]) zh!"外接射頻功率放大器" zh!"發射機" = true := by decide +kernel

/-- 固定通信業務管理規則 第 2 條：「內陸鏈路設施」的定義用到「國際海纜登陸站」，「國際海纜登陸站」的定義又用到「內陸鏈路設施」 -/
theorem c_2bdcca1641 : circular (law_K0060050.defs [(2, 0)]) zh!"內陸鏈路設施" zh!"國際海纜登陸站" = true := by decide +kernel

/-- 液化氣體船構造與設備規則 第 3 條：「貨物圍護系統」的定義用到「貨艙空間」，「貨艙空間」的定義又用到「貨物圍護系統」 -/
theorem c_13cda8d061 : circular (law_K0070038.defs [(3, 0)]) zh!"貨物圍護系統" zh!"貨艙空間" = true := by decide +kernel

/-- 民用航空運輸業管理規則 第 2 條：「不定期航空運輸業務」的定義用到「包機」，「包機」的定義又用到「不定期航空運輸業務」 -/
theorem c_7953ab9a6e : circular (law_K0090003.defs [(2, 0)]) zh!"不定期航空運輸業務" zh!"包機" = true := by decide +kernel

/-- 漁船船員管理規則 第 2 條：「幹部船員」的定義用到「船副」，「船副」的定義又用到「幹部船員」 -/
theorem c_1adae91b1a : circular (law_M0050006.defs [(2, 0)]) zh!"幹部船員" zh!"船副" = true := by decide +kernel

/-- 漁船船員管理規則 第 2 條：「大管輪」的定義用到「幹部船員」，「幹部船員」的定義又用到「大管輪」 -/
theorem c_b1e1e89af7 : circular (law_M0050006.defs [(2, 0)]) zh!"大管輪" zh!"幹部船員" = true := by decide +kernel

/-- 一般廢棄物回收清除處理辦法 第 2 條：「回收」的定義用到「資源垃圾」，「資源垃圾」的定義又用到「回收」 -/
theorem c_a0fdd38689 : circular (law_O0050024.defs [(2, 0)]) zh!"回收" zh!"資源垃圾" = true := by decide +kernel

/-- 廢照明光源回收貯存清除處理方法及設施標準 第 2 條：「回收」的定義用到「廢照明光源」，「廢照明光源」的定義又用到「回收」 -/
theorem c_1ea98ac458 : circular (law_O0050056.defs [(2, 0)]) zh!"回收" zh!"廢照明光源" = true := by decide +kernel

/-- 各級法院辦理民事事件遠距審理及文書傳送辦法 第 2 條：「遠距審理設備」的定義用到「陳述人」，「陳述人」的定義又用到「遠距審理設備」 -/
theorem c_91b902725f : circular (law_B0010033.defs [(2, 0)]) zh!"遠距審理設備" zh!"陳述人" = true := by decide +kernel

/-- 公路通行費徵收管理辦法 第 2 條：「人工收費」的定義用到「通行票證」，「通行票證」的定義又用到「人工收費」 -/
theorem c_27c603217a : circular (law_K0040047.defs [(2, 0)]) zh!"人工收費" zh!"通行票證" = true := by decide +kernel

/-- 蒙特婁議定書列管化學物質管理辦法 第 2 條：「列管化學物質」的定義用到「回用」，「回用」的定義又用到「列管化學物質」 -/
theorem c_41cb7d531c : circular (law_O0020074.defs [(2, 0)]) zh!"列管化學物質" zh!"回用" = true := by decide +kernel

/-- 個人生物特徵識別資料蒐集管理及運用辦法 第 2 條：「個人生物特徵識別資料」的定義用到「辨識」，「辨識」的定義又用到「個人生物特徵識別資料」 -/
theorem c_323ed4786b : circular (law_D0080173.defs [(2, 0)]) zh!"個人生物特徵識別資料" zh!"辨識" = true := by decide +kernel

/-- 興辦工業人使用毗連非都市土地擴展計畫申請審查辦法 第 3 條：「原廠」的定義用到「設置污染防治設備」，「設置污染防治設備」的定義又用到「原廠」 -/
theorem c_a1d693d7e5 : circular (law_J0030099.defs [(3, 0)]) zh!"原廠" zh!"設置污染防治設備" = true := by decide +kernel

/-- 收容聲請事件移送及遠距審理作業實施辦法 第 2 條：「收容聲請事件」的定義用到「行政法院」，「行政法院」的定義又用到「收容聲請事件」 -/
theorem c_269ce4878e : circular (law_D0080197.defs [(2, 0)]) zh!"收容聲請事件" zh!"行政法院" = true := by decide +kernel

/-- 公立國民小學及國民中學變更或停辦準則 第 3 條：「改名」的定義用到「變更」，「變更」的定義又用到「改名」 -/
theorem c_657dea2eb5 : circular (law_H0070070.defs [(3, 0)]) zh!"改名" zh!"變更" = true := by decide +kernel

/-- 飼料或飼料添加物輸入查驗辦法 第 2 條：「取樣檢驗」的定義用到「查驗」，「查驗」的定義又用到「取樣檢驗」 -/
theorem c_2de4080bae : circular (law_M0060091.defs [(2, 0)]) zh!"取樣檢驗" zh!"查驗" = true := by decide +kernel

/-- 電信號碼申請及核配辦法 第 2 條：「編碼」的定義用到「電信號碼」，「電信號碼」的定義又用到「編碼」 -/
theorem c_33d3562e1a : circular (law_K0060119.defs [(2, 0)]) zh!"編碼" zh!"電信號碼" = true := by decide +kernel

/-- 電信事業用戶查詢通信紀錄及帳務紀錄作業辦法 第 2 條：「帳務紀錄」的定義用到「用戶」，「用戶」的定義又用到「帳務紀錄」 -/
theorem c_bb9ebbc905 : circular (law_K0060125.defs [(2, 0)]) zh!"帳務紀錄" zh!"用戶" = true := by decide +kernel

/-- 商業事件遠距審理及文書傳送辦法 第 2 條：「遠距審理設備」的定義用到「陳述人」，「陳述人」的定義又用到「遠距審理設備」 -/
theorem c_5c45c3df6a : circular (law_B0010075.defs [(2, 0)]) zh!"遠距審理設備" zh!"陳述人" = true := by decide +kernel

/-- 地熱能發電示範獎勵辦法 第 3 條：「探勘獎勵金」的定義用到「申請人」，「申請人」的定義又用到「探勘獎勵金」 -/
theorem c_7eb0a3b277 : circular (law_J0130097.defs [(3, 0)]) zh!"探勘獎勵金" zh!"申請人" = true := by decide +kernel

/-- 溫室氣體減量額度交易拍賣及移轉管理辦法 第 2 條：「交易」的定義用到「移轉」，「移轉」的定義又用到「交易」 -/
theorem c_46c682ab4e : circular (law_O0020138.defs [(2, 0)]) zh!"交易" zh!"移轉" = true := by decide +kernel

/-- 洗錢防制法第十七條第四項申報通報資料管理運用辦法 第 2 條：「金融情報」的定義用到「金融情資」，「金融情資」的定義又用到「金融情報」 -/
theorem c_92a7d0d616 : circular (law_I0030064.defs [(2, 0)]) zh!"金融情報" zh!"金融情資" = true := by decide +kernel

/-- 工程安全設計及整體工程統合管理辦法 第 2 條：「工程規劃」的定義用到「工程設計」，「工程設計」的定義又用到「工程規劃」 -/
theorem c_17defd9887 : circular (law_N0060088.defs [(2, 0)]) zh!"工程規劃" zh!"工程設計" = true := by decide +kernel

/-- 戒嚴時期不當叛亂暨匪諜審判案件補償條例 第 2 條：《戡亂時期檢肅匪諜條例》已廢止 -/
theorem m_9f9a7b1fa9 : namesRepealed law_C0000012 zh!"戡亂時期檢肅匪諜條例" (law_F0120018.nodes (2, 0)) = true := by decide +kernel

/-- 戒嚴時期不當叛亂暨匪諜審判案件補償條例 第 15-1 條：《戡亂時期檢肅匪諜條例》已廢止 -/
theorem m_95aea301d2 : namesRepealed law_C0000012 zh!"戡亂時期檢肅匪諜條例" (law_F0120018.nodes (15, 1)) = true := by decide +kernel

/-- 立法院組織法 第 33-1 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_606370e7fc : namesRepealed law_S0020003 zh!"雇員管理規則" (law_A0010044.nodes (33, 1)) = true := by decide +kernel

/-- 行政法院組織法 第 23 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_5afc981001 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_A0010055.nodes (23, 0)) = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 3 條：《懲治叛亂條例》已廢止 -/
theorem m_35400a459e : namesRepealed law_C0000010 zh!"懲治叛亂條例" (law_C0010007.nodes (3, 0)) = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 3 條：《懲治叛亂條例》已廢止 -/
theorem m_b485311502 : namesRepealed law_C0000010 zh!"懲治叛亂條例" (law_C0010017.nodes (3, 0)) = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem m_825670ba51 : namesRepealed law_C0000005 zh!"懲治盜匪條例" (law_C0010018.nodes (3, 0)) = true := by decide +kernel

/-- 戒治處分執行條例 第 6 條：《兒童福利法》已廢止 -/
theorem m_2f39e319c8 : namesRepealed law_D0050002 zh!"兒童福利法" (law_C0010023.nodes (6, 0)) = true := by decide +kernel

/-- 海上捕獲條例 第 38 條：《軍事徵用法》已廢止 -/
theorem m_ca77d08985 : namesRepealed law_F0070004 zh!"軍事徵用法" (law_F0120006.nodes (38, 0)) = true := by decide +kernel

/-- 財務罰鍰處理暫行條例 第 8 條：《國家總動員法》已廢止 -/
theorem m_ffcf224c3f : namesRepealed law_A0030024 zh!"國家總動員法" (law_G0340023.nodes (8, 0)) = true := by decide +kernel

/-- 教育人員任用條例 第 21 條：《技術人員任用條例》已廢止 -/
theorem m_1dfa9f14da : namesRepealed law_S0020029 zh!"技術人員任用條例" (law_H0150017.nodes (21, 0)) = true := by decide +kernel

/-- 保安處分執行法 第 85 條：《違警罰法》已廢止 -/
theorem m_059196ba9f : namesRepealed law_D0080077 zh!"違警罰法" (law_I0030002.nodes (85, 0)) = true := by decide +kernel

/-- 專利審查官資格條例 第 4 條：《技術人員任用條例》已廢止 -/
theorem m_7eb7966aa8 : namesRepealed law_S0020029 zh!"技術人員任用條例" (law_J0070009.nodes (4, 0)) = true := by decide +kernel

/-- 交通部基隆港務局棧埠管理處組織條例 第 1 條：《交通部基隆港務局組織條例》已廢止 -/
theorem m_f5587226bf : namesRepealed law_K0000063 zh!"交通部基隆港務局組織條例" (law_K0000064.nodes (1, 0)) = true := by decide +kernel

/-- 交通部基隆港務局蘇澳港分局組織條例 第 1 條：《交通部基隆港務局組織條例》已廢止 -/
theorem m_b4b7bf7a92 : namesRepealed law_K0000063 zh!"交通部基隆港務局組織條例" (law_K0000068.nodes (1, 0)) = true := by decide +kernel

/-- 交通部臺中港務局船舶機械修造工廠組織條例 第 1 條：《交通部臺中港務局組織條例》已廢止 -/
theorem m_50787ab71c : namesRepealed law_K0000070 zh!"交通部臺中港務局組織條例" (law_K0000073.nodes (1, 0)) = true := by decide +kernel

/-- 交通部高雄港務局安平港分局組織條例 第 1 條：《交通部高雄港務局組織條例》已廢止 -/
theorem m_9ee45bb1dd : namesRepealed law_K0000074 zh!"交通部高雄港務局組織條例" (law_K0000078.nodes (1, 0)) = true := by decide +kernel

/-- 道路交通管理處罰條例 第 37 條：《檢肅流氓條例》已廢止 -/
theorem m_31dc526cef : namesRepealed law_D0080051 zh!"檢肅流氓條例" (law_K0040012.nodes (37, 0)) = true := by decide +kernel

/-- 藥事法 第 97-1 條：《醫療器材查驗登記審查準則》已廢止 -/
theorem m_56b19ae611 : namesRepealed law_L0030055 zh!"醫療器材查驗登記審查準則" (law_L0030001.nodes (97, 1)) = true := by decide +kernel

/-- 香港澳門關係條例 第 21 條：《外國人應專門職業及技術人員考試條例》已廢止 -/
theorem m_0ae41f25ff : namesRepealed law_R0040008 zh!"外國人應專門職業及技術人員考試條例" (law_Q0010003.nodes (21, 0)) = true := by decide +kernel

/-- 信託業法 第 42 條：《信託業內部控制及稽核制度實施辦法》已廢止 -/
theorem m_23cabdeac5 : namesRepealed law_G0310031 zh!"信託業內部控制及稽核制度實施辦法" (law_G0310027.nodes (42, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例 第 2 條：《學校教職員退休條例》已廢止 -/
theorem m_43a7d706f7 : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_S0080016.nodes (2, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例 第 23 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_0390bd4691 : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080016.nodes (23, 0)) = true := by decide +kernel

/-- 行政院功能業務與組織調整條例 第 12 條：《公務人員退休法》已廢止 -/
theorem m_8f51d68a00 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_A0010091.nodes (12, 0)) = true := by decide +kernel

/-- 幼兒教育及照顧法 第 63 條：《幼稚教育法》已廢止 -/
theorem m_ca7ad3dac4 : namesRepealed law_H0070007 zh!"幼稚教育法" (law_H0070031.nodes (63, 0)) = true := by decide +kernel

/-- 公立高級中等以下學校委託私人辦理實驗教育條例 第 16 條：《學校教職員退休條例》已廢止 -/
theorem m_7d4457a97a : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_H0070062.nodes (16, 0)) = true := by decide +kernel

/-- 金融科技發展與創新實驗條例 第 5 條：《電子票證發行管理條例》已廢止 -/
theorem m_cbb17f57f0 : namesRepealed law_G0380207 zh!"電子票證發行管理條例" (law_G0380254.nodes (5, 0)) = true := by decide +kernel

/-- 戒嚴時期不當叛亂暨匪諜審判案件受裁判者補償金核發標準 第 11-1 條：《戡亂時期檢肅匪諜條例》已廢止 -/
theorem m_47e34831e6 : namesRepealed law_C0000012 zh!"戡亂時期檢肅匪諜條例" (law_F0120019.nodes (11, 1)) = true := by decide +kernel

/-- 國家元勛發給特卹金標準 第 1 條：《公務人員撫卹法》已廢止 -/
theorem m_1a5b69a84d : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_A0030010.nodes (1, 0)) = true := by decide +kernel

/-- 土地登記規則 第 29 條：《國民住宅條例施行細則》已廢止 -/
theorem m_ed27255636 : namesRepealed law_D0070082 zh!"國民住宅條例施行細則" (law_D0060003.nodes (29, 0)) = true := by decide +kernel

/-- 非都市土地使用管制規則 第 9-1 條：《促進產業升級條例》已廢止 -/
theorem m_a04bb9af0f : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_D0060013.nodes (9, 1)) = true := by decide +kernel

/-- 非都市土地使用管制規則 第 31 條：《促進產業升級條例》已廢止 -/
theorem m_259b28c7b3 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_D0060013.nodes (31, 0)) = true := by decide +kernel

/-- 建築技術規則建築設計施工編 第 269 條：《獎勵投資條例》已廢止 -/
theorem m_119692dcf1 : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_D0070115.nodes (269, 0)) = true := by decide +kernel

/-- 臺灣警察專科學校辦事細則 第 34 條：《事務管理規則》已廢止 -/
theorem m_fc3d67aea0 : namesRepealed law_A0030027 zh!"事務管理規則" (law_D0080096.nodes (34, 0)) = true := by decide +kernel

/-- 退伍除役軍官士官退除給與其他現金給與補償金發給辦法 第 2 條：《陸海空軍軍官服役條例》已廢止 -/
theorem m_fd6915d3b9 : namesRepealed law_F0040003 zh!"陸海空軍軍官服役條例" (law_F0030034.nodes (2, 0)) = true := by decide +kernel

/-- 退伍除役軍官士官退除給與其他現金給與補償金發給辦法 第 3 條：《陸海空軍軍官服役條例》已廢止 -/
theorem m_e3d46ba75d : namesRepealed law_F0040003 zh!"陸海空軍軍官服役條例" (law_F0030034.nodes (3, 0)) = true := by decide +kernel

/-- 國庫法施行細則 第 16 條：《中央政府各機關專戶存管款項收支管理辦法》已廢止 -/
theorem m_e62cffdbdf : namesRepealed law_G0320010 zh!"中央政府各機關專戶存管款項收支管理辦法" (law_G0320004.nodes (16, 0)) = true := by decide +kernel

/-- 營利事業委託會計師查核簽證申報所得稅辦法 第 3 條：《獎勵投資條例》已廢止 -/
theorem m_1df82f579f : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_G0340009.nodes (3, 0)) = true := by decide +kernel

/-- 土地稅法施行細則 第 10 條：《國民住宅條例》已廢止 -/
theorem m_0b78884ba6 : namesRepealed law_D0070081 zh!"國民住宅條例" (law_G0340097.nodes (10, 0)) = true := by decide +kernel

/-- 銀行間徵信資料處理交換服務事業許可及管理辦法 第 5 條：《電子票證發行管理條例》已廢止 -/
theorem m_eed79de1d4_2 : namesRepealed law_G0380207 zh!"電子票證發行管理條例" (law_G0380100.nodes (5, 0)) = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 13 條：《保險公司設立標準》已廢止 -/
theorem m_85b9c4e8c5 : namesRepealed law_G0390013 zh!"保險公司設立標準" (law_G0400028.nodes (13, 0)) = true := by decide +kernel

/-- 期貨商設置標準 第 4 條：《國外期貨交易法》已廢止 -/
theorem m_4934eee063 : namesRepealed law_G0400102 zh!"國外期貨交易法" (law_G0400105.nodes (4, 0)) = true := by decide +kernel

/-- 九二一地震災區歷史建築補助獎勵辦法 第 1 條：《九二一震災重建暫行條例》已廢止 -/
theorem m_4953e5951a : namesRepealed law_A0030110 zh!"九二一震災重建暫行條例" (law_H0170025.nodes (1, 0)) = true := by decide +kernel

/-- 行政執行官甄審及訓練辦法 第 1 條：《法務部行政執行署組織條例》已廢止 -/
theorem m_ba5914d5e5 : namesRepealed law_I0000016 zh!"法務部行政執行署組織條例" (law_I0010022.nodes (1, 0)) = true := by decide +kernel

/-- 少年輔育院學生接見規則 第 1 條：《少年輔育院條例》已廢止 -/
theorem m_fea864f285 : namesRepealed law_I0040019 zh!"少年輔育院條例" (law_I0040022.nodes (1, 0)) = true := by decide +kernel

/-- 保安處分累進處遇規程 第 18 條：《竊盜犯贓物犯保安處分條例》已廢止 -/
theorem m_6238de0770 : namesRepealed law_I0030004 zh!"竊盜犯贓物犯保安處分條例" (law_I0040026.nodes (18, 0)) = true := by decide +kernel

/-- 少年矯正學校學生學籍管理辦法 第 6 條：《職業學校學生成績考查辦法》已廢止 -/
theorem m_ac4d2c48be : namesRepealed law_H0040013 zh!"職業學校學生成績考查辦法" (law_I0040046.nodes (6, 0)) = true := by decide +kernel

/-- 公營事業移轉民營條例施行細則 第 19 條：《公務人員退休法》已廢止 -/
theorem m_74f4b7d16d : namesRepealed law_S0080001 zh!"公務人員退休法" (law_J0120045.nodes (19, 0)) = true := by decide +kernel

/-- 公營事業移轉民營條例施行細則 第 19 條：《公務人員撫卹法》已廢止 -/
theorem m_4a65d6abac : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_J0120045.nodes (19, 0)) = true := by decide +kernel

/-- 營造業購置自動化設備或技術及防治污染設備或技術適用投資抵減辦法 第 8 條：《促進產業升級條例》已廢止 -/
theorem m_bd0a22a722 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_J0040034.nodes (8, 0)) = true := by decide +kernel

/-- 放射性物質安全運送規則 第 30 條：《危險物及有害物通識規則》已廢止 -/
theorem m_5db9667c52 : namesRepealed law_N0060036 zh!"危險物及有害物通識規則" (law_J0160005.nodes (30, 0)) = true := by decide +kernel

/-- 交通部所屬郵電事業人員退休規則 第 12 條：《國內出差旅費規則》已廢止 -/
theorem m_4d32143629 : namesRepealed law_T0020003 zh!"國內出差旅費規則" (law_K0020009.nodes (12, 0)) = true := by decide +kernel

/-- 專用電信設置使用及連接公共通信系統管理辦法 第 13 條：《電波監理業務管理辦法》已廢止 -/
theorem m_dc72147e84 : namesRepealed law_K0060013 zh!"電波監理業務管理辦法" (law_K0060015.nodes (13, 0)) = true := by decide +kernel

/-- 學術試驗無線電臺管理辦法 第 17 條：《電波監理業務管理辦法》已廢止 -/
theorem m_5ee2ee6f72 : namesRepealed law_K0060013 zh!"電波監理業務管理辦法" (law_K0060037.nodes (17, 0)) = true := by decide +kernel

/-- 第二類電信事業管理規則 第 28 條：《電信號碼管理辦法》已廢止 -/
theorem m_460f22c88b : namesRepealed law_K0060066 zh!"電信號碼管理辦法" (law_K0060038.nodes (28, 0)) = true := by decide +kernel

/-- 第二類電信事業管理規則 第 28 條：《電信號碼管理辦法》已廢止 -/
theorem m_3fb11b8dd4 : namesRepealed law_K0060066 zh!"電信號碼管理辦法" (law_K0060038.nodes (28, 0)) = true := by decide +kernel

/-- 電信管制射頻器材管理辦法 第 6 條：《電波監理業務管理辦法》已廢止 -/
theorem m_9b18e40bbb : namesRepealed law_K0060013 zh!"電波監理業務管理辦法" (law_K0060048.nodes (6, 0)) = true := by decide +kernel

/-- 固定通信業務管理規則 第 73 條：《號碼可攜服務管理辦法》已廢止 -/
theorem m_f6227f77ef : namesRepealed law_K0060070 zh!"號碼可攜服務管理辦法" (law_K0060050.nodes (73, 0)) = true := by decide +kernel

/-- 船舶設備規則 第 223 條：《海水污染管理規則》已廢止 -/
theorem m_42a44fea8d : namesRepealed law_K0080007 zh!"海水污染管理規則" (law_K0070016.nodes (223, 0)) = true := by decide +kernel

/-- 醫療廢棄物共同清除處理機構管理辦法 第 3 條：《行政院衛生署監督衛生財團法人準則》已廢止 -/
theorem m_9b297145d5 : namesRepealed law_L0020016 zh!"行政院衛生署監督衛生財團法人準則" (law_L0020069.nodes (3, 0)) = true := by decide +kernel

/-- 農產品批發市場管理辦法 第 18 條：《屠宰牲畜管理辦法》已廢止 -/
theorem m_64d0a2b7a9 : namesRepealed law_M0060014 zh!"屠宰牲畜管理辦法" (law_M0030072.nodes (18, 0)) = true := by decide +kernel

/-- 公害糾紛處理收費辦法 第 12 條：《國內出差旅費規則》已廢止 -/
theorem m_cb8df3c05b : namesRepealed law_T0020003 zh!"國內出差旅費規則" (law_O0080003.nodes (12, 0)) = true := by decide +kernel

/-- 臺灣地區與大陸地區人民關係條例施行細則 第 31 條：《公務人員退休法》已廢止 -/
theorem m_06d7ff09a1 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_Q0010002.nodes (31, 0)) = true := by decide +kernel

/-- 公務人員升官等考試法施行細則 第 4 條：《派用人員派用條例》已廢止 -/
theorem m_3845cf663a : namesRepealed law_S0020016 zh!"派用人員派用條例" (law_R0030036.nodes (4, 0)) = true := by decide +kernel

/-- 臺灣省縣市長鄉鎮縣轄市長退職酬勞金給與辦法 第 6 條：《懲治叛亂條例》已廢止 -/
theorem m_9c32cfa555 : namesRepealed law_C0000010 zh!"懲治叛亂條例" (law_S0030017.nodes (6, 0)) = true := by decide +kernel

/-- 軍事學校聘任教職員退休辦法 第 2 條：《學校教職員退休條例》已廢止 -/
theorem m_a513db2b3e : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_S0080017.nodes (2, 0)) = true := by decide +kernel

/-- 期貨經理事業設置標準 第 5 條：《國外期貨交易法》已廢止 -/
theorem m_61a88d23ea : namesRepealed law_G0400102 zh!"國外期貨交易法" (law_G0400114.nodes (5, 0)) = true := by decide +kernel

/-- 交通部高雄港務局辦事細則 第 6 條：《商港棧埠管理規則》已廢止 -/
theorem m_556023a612 : namesRepealed law_K0080008 zh!"商港棧埠管理規則" (law_K0010035.nodes (6, 0)) = true := by decide +kernel

/-- 軍事學校設立變更停辦標準 第 7 條：《職業學校法》已廢止 -/
theorem m_191e567d8f : namesRepealed law_H0040006 zh!"職業學校法" (law_F0080013.nodes (7, 0)) = true := by decide +kernel

/-- 支領月退休給與之公務人員赴大陸地區長期居住改領停領及恢復退休給與處理辦法 第 2 條：《公務人員退休法》已廢止 -/
theorem m_be67cc7b42 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080019.nodes (2, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 6 條：《政務人員退職酬勞金給與條例施行細則》已廢止 -/
theorem m_8fa4dcde02 : namesRepealed law_S0080005 zh!"政務人員退職酬勞金給與條例施行細則" (law_S0080020.nodes (6, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 28 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_b3a416854f : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080020.nodes (28, 0)) = true := by decide +kernel

/-- 經濟部能源委員會現職人員轉任經濟部能源局比照改任官職等級及退撫事項辦法 第 4 條：《公務人員退休法》已廢止 -/
theorem m_c7eda7f671 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080023.nodes (4, 0)) = true := by decide +kernel

/-- 執行第五類傳染病防治工作致傷病或死亡補助辦法 第 6 條：《公務人員撫卹法》已廢止 -/
theorem m_eae414055b : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_L0050027.nodes (6, 0)) = true := by decide +kernel

/-- 交通部臺灣鐵路管理局臺北工務段辦事細則 第 7 條：《事務管理規則》已廢止 -/
theorem m_289972f7c5 : namesRepealed law_A0030027 zh!"事務管理規則" (law_K0010092.nodes (7, 0)) = true := by decide +kernel

/-- 交通部臺灣鐵路管理局花蓮工務段辦事細則 第 7 條：《事務管理規則》已廢止 -/
theorem m_f30ffe170e : namesRepealed law_A0030027 zh!"事務管理規則" (law_K0010096.nodes (7, 0)) = true := by decide +kernel

/-- 無線寬頻接取業務管理規則 第 61 條：《電信普及服務管理辦法》已廢止 -/
theorem m_7b053405fe : namesRepealed law_K0060059 zh!"電信普及服務管理辦法" (law_K0060080.nodes (61, 0)) = true := by decide +kernel

/-- 救護車裝備標準及管理辦法 第 2 條：《救護車裝備標準》已廢止 -/
theorem m_e5425711af : namesRepealed law_L0020048 zh!"救護車裝備標準" (law_L0020145.nodes (2, 0)) = true := by decide +kernel

/-- 語言治療師法施行細則 第 12 條：《少年福利法》已廢止 -/
theorem m_14279f5b4c : namesRepealed law_D0050024 zh!"少年福利法" (law_L0020147.nodes (12, 0)) = true := by decide +kernel

/-- 金融機構承受災區放款擔保品全部毀損或滅失補助辦法 第 1 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem m_2789f82895 : namesRepealed law_A0030237 zh!"莫拉克颱風災後重建特別條例" (law_M0070063.nodes (1, 0)) = true := by decide +kernel

/-- 中央健康保險局現職人員轉任行政院衛生署中央健康保險局比照改任官職等級及退撫事項辦法 第 4 條：《公務人員撫卹法》已廢止 -/
theorem m_40049f3b34 : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_S0080027.nodes (4, 0)) = true := by decide +kernel

/-- 產業創新條例施行細則 第 2 條：《促進產業升級條例》已廢止 -/
theorem m_ec8aa1eb4f : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_J0040055.nodes (2, 0)) = true := by decide +kernel

/-- 產業園區用地變更規劃辦法 第 35 條：《獎勵投資條例》已廢止 -/
theorem m_4f67ca8aae : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_J0030114.nodes (35, 0)) = true := by decide +kernel

/-- 行政院功能業務與組織調整暫行條例施行期間各機關依組織法規聘任人員權益保障處理辦法 第 5 條：《學校教職員退休條例》已廢止 -/
theorem m_28871b5f60 : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_S0110041.nodes (5, 0)) = true := by decide +kernel

/-- 金門馬祖地區原土地所有權人申請返還土地實施辦法 第 3 條：《金門馬祖東沙南沙地區安全及輔導條例》已廢止 -/
theorem m_4a409c34f8 : namesRepealed law_F0070011 zh!"金門馬祖東沙南沙地區安全及輔導條例" (law_D0060116.nodes (3, 0)) = true := by decide +kernel

/-- 幼兒園及其分班基本設施設備標準 第 29 條：《幼稚教育法》已廢止 -/
theorem m_b923ff15e5 : namesRepealed law_H0070007 zh!"幼稚教育法" (law_H0070037.nodes (29, 0)) = true := by decide +kernel

/-- 公立幼兒園教保服務人員請假辦法 第 3 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_6354b59b76 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_H0070052.nodes (3, 0)) = true := by decide +kernel

/-- 行動寬頻業務管理規則 第 54 條：《電信號碼管理辦法》已廢止 -/
theorem m_0e9bc97f22 : namesRepealed law_K0060066 zh!"電信號碼管理辦法" (law_K0060091.nodes (54, 0)) = true := by decide +kernel

/-- 行動寬頻業務管理規則 第 80 條：《電信號碼管理辦法》已廢止 -/
theorem m_82daf2cbdd : namesRepealed law_K0060066 zh!"電信號碼管理辦法" (law_K0060091.nodes (80, 0)) = true := by decide +kernel

/-- 政府機關（構）改制行政法人隨同移轉繼續任用人員人事管理辦法 第 7 條：《公務人員撫卹法》已廢止 -/
theorem m_c908ca0aa1 : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_S0020058.nodes (7, 0)) = true := by decide +kernel

/-- 法官退養金給與辦法 第 2 條：《公務人員退休法》已廢止 -/
theorem m_f4c85cf1a3 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080032.nodes (2, 0)) = true := by decide +kernel

/-- 廣播事業設立許可辦法 第 48 條：《無線電頻率使用費收費標準》已廢止 -/
theorem m_19bb357626 : namesRepealed law_K0060081 zh!"無線電頻率使用費收費標準" (law_K0060098.nodes (48, 0)) = true := by decide +kernel

/-- 退休公務人員一次退休金與養老給付優惠存款辦法（107.03.21訂定） 第 3 條：《公務人員退休法》已廢止 -/
theorem m_101d68a368 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080036.nodes (3, 0)) = true := by decide +kernel

/-- 公務人員退休資遣撫卹法施行細則 第 13 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_b43a785732 : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080035.nodes (13, 0)) = true := by decide +kernel

/-- 公務人員退休資遣撫卹法施行細則 第 100 條：《公務人員退休法》已廢止 -/
theorem m_059ad358a2 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080035.nodes (100, 0)) = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 9 條：《學校教職員退休條例》已廢止 -/
theorem m_650dad5abf : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_H0150051.nodes (9, 0)) = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 29 條：《學校教職員退休條例》已廢止 -/
theorem m_4c1d1c473d : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_H0150051.nodes (29, 0)) = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 52 條：《學校教職員退休條例》已廢止 -/
theorem m_685b005fde : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_H0150051.nodes (52, 0)) = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 100 條：《學校教職員退休條例》已廢止 -/
theorem m_6d70038ef0 : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_H0150051.nodes (100, 0)) = true := by decide +kernel

/-- 行政院農業委員會對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem m_75614d60cb : namesRepealed law_L0050039 zh!"嚴重特殊傳染性肺炎防治及紓困振興特別條例" (law_M0020036.nodes (1, 0)) = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem m_e94a219b5e : namesRepealed law_L0050039 zh!"嚴重特殊傳染性肺炎防治及紓困振興特別條例" (law_L0050043.nodes (1, 0)) = true := by decide +kernel

/-- 因應嚴重特殊傳染性肺炎振興三倍券發放辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem m_e0814c2d84 : namesRepealed law_L0050039 zh!"嚴重特殊傳染性肺炎防治及紓困振興特別條例" (law_J0140019.nodes (1, 0)) = true := by decide +kernel

/-- 司法院及所屬機關公務員辦公時數規則 第 5 條：《紀念日及節日實施辦法》已廢止 -/
theorem m_e12e91cdfe : namesRepealed law_D0020033 zh!"紀念日及節日實施辦法" (law_A0020206.nodes (5, 0)) = true := by decide +kernel

/-- 衛生福利部因應疫後補助國民年金保險費辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem m_909d0cb584 : namesRepealed law_A0030343 zh!"疫後強化經濟與社會韌性及全民共享經濟成果特別條例" (law_D0050211.nodes (1, 0)) = true := by decide +kernel

/-- 交通部促進公共運輸使用補助辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem m_002098dca3 : namesRepealed law_A0030343 zh!"疫後強化經濟與社會韌性及全民共享經濟成果特別條例" (law_K0020070.nodes (1, 0)) = true := by decide +kernel

/-- 加氫站銷售氫燃料經營許可管理辦法 第 10 條：《促進產業升級條例》已廢止 -/
theorem m_117ed29138 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_J0130098.nodes (10, 0)) = true := by decide +kernel

/-- 醫療法施行細則 第 30 條：「第四十四第二項」少了「條」字 -/
theorem w_7a4d1205f9 : hasMissingWord (law_L0020023.lines (30, 0)) zh!"第四十四第二項" zh!"第四十四條第二項" = true := by decide +kernel

/-- 智慧財產案件審理細則 第 47 條：「第三十六第三項」少了「條」字 -/
theorem w_db49dbfded : hasMissingWord (law_A0030222.lines (47, 0)) zh!"第三十六第三項" zh!"第三十六條第三項" = true := by decide +kernel

/-- 證券業辦理外匯業務管理辦法 第 47 條：「第二十二之四第一項」少了「條」字 -/
theorem w_bb35d4602a : hasMissingWord (law_G0450015.lines (47, 0)) zh!"第二十二之四第一項" zh!"第二十二條之四第一項" = true := by decide +kernel
end TaiwanLaw.Statutes
