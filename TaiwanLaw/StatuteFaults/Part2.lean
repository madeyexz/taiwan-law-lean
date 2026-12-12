-- Written by scripts/statutes.py from the Laws & Regulations Database. Do not edit.
import TaiwanLaw.StatuteFaults.Data

set_option maxRecDepth 100000

namespace TaiwanLaw.Statutes

/-- Lean reads the same paragraphs, items and sub-items from 《中華民國憲法增修條文》 as the script. -/
theorem parse_A0000002 : law_A0000002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國史館組織條例》 as the script. -/
theorem parse_A0010017 : law_A0010017.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《法院組織法》 as the script. -/
theorem parse_A0010053 : law_A0010053.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((114, 1), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《少年及家事法院組織法》 as the script. -/
theorem parse_A0010100 : law_A0010100.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《憲法訴訟卷宗保管歸檔及保存辦法》 as the script. -/
theorem parse_A0020200 : law_A0020200.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《機關公文傳真作業辦法》 as the script. -/
theorem parse_A0030031 : law_A0030031.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((14, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行政訴訟法》 as the script. -/
theorem parse_A0030154 : law_A0030154.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((241, 1), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《各級法院法官自律實施辦法》 as the script. -/
theorem parse_A0030249 : law_A0030249.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 1), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《特種勤務條例施行細則》 as the script. -/
theorem parse_A0030270 : law_A0030270.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((21, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《民法》 as the script. -/
theorem parse_B0000001 : law_B0000001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((845, 0), false, [[]]), ((846, 0), false, [[]]), ((1052, 1), false, [[]]), ((1079, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《提存法施行細則》 as the script. -/
theorem parse_B0010013 : law_B0010013.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((30, 0), false, [[0, 0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《商業事件遠距審理及文書傳送辦法》 as the script. -/
theorem parse_B0010075 : law_B0010075.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《刑事訴訟法》 as the script. -/
theorem parse_C0010001 : law_C0010001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0]]), ((29, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中華民國七十七年罪犯減刑條例》 as the script. -/
theorem parse_C0010017 : law_C0010017.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0]]), ((4, 0), false, [[0, 0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國民法官個人資料保護辦法》 as the script. -/
theorem parse_C0010044 : law_C0010044.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公職人員選舉罷免法》 as the script. -/
theorem parse_D0020010 : law_D0020010.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((89, 0), false, [[]]), ((91, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《祭祀公業條例》 as the script. -/
theorem parse_D0020063 : law_D0020063.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 2, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《兒童及少年福利與權益保障法》 as the script. -/
theorem parse_D0050001 : law_D0050001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((47, 0), false, [[], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《合作社法》 as the script. -/
theorem parse_D0050112 : law_D0050112.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((13, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《衛生福利部關懷弱勢加發生活補助及擴大實（食）物銀行補助辦法》 as the script. -/
theorem parse_D0050212 : law_D0050212.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《非都市土地使用管制規則》 as the script. -/
theorem parse_D0060013 : law_D0060013.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 1), false, [[], [0, 0], [], [], [], []]), ((22, 0), false, [[0, 0, 0, 0, 0, 0, 0], [], [], [], []]), ((22, 2), false, [[], [], [], [], [], []]), ((31, 0), false, [[0, 0], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《地籍清理條例》 as the script. -/
theorem parse_D0060089 : law_D0060089.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((33, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《金門馬祖地區原土地所有權人申請返還土地實施辦法》 as the script. -/
theorem parse_D0060116 : law_D0060116.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《區域計畫法施行細則》 as the script. -/
theorem parse_D0070031 : law_D0070031.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((15, 0), false, [[0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《建築師法施行細則》 as the script. -/
theorem parse_D0070125 : law_D0070125.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《警察人員互助共濟辦法》 as the script. -/
theorem parse_D0080022 : law_D0080022.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《臺灣警察專科學校辦事細則》 as the script. -/
theorem parse_D0080096 : law_D0080096.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((34, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《收容聲請事件移送及遠距審理作業實施辦法》 as the script. -/
theorem parse_D0080197 : law_D0080197.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公共危險物品及可燃性高壓氣體製造儲存處理場所設置標準暨安全管理辦法》 as the script. -/
theorem parse_D0120025 : law_D0120025.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((24, 0), false, [[3, 0, 0, 0, 0], []]), ((75, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《客家委員會對受嚴重特殊傳染性肺炎影響發生營運困難產業振興辦法》 as the script. -/
theorem parse_D0140025 : law_D0140025.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《軍事學校設立變更停辦標準》 as the script. -/
theorem parse_F0080013 : law_F0080013.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《戒嚴時期不當叛亂暨匪諜審判案件補償條例》 as the script. -/
theorem parse_F0120018 : law_F0120018.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[], [], [], []]), ((9, 0), false, [[], [], []]), ((15, 1), false, [[0, 0, 0, 0]]), ((15, 2), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《信託業法》 as the script. -/
theorem parse_G0310027 : law_G0310027.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((42, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《原臺灣省菸酒公賣局現職人員離退辦法》 as the script. -/
theorem parse_G0330028 : law_G0330028.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《營利事業委託會計師查核簽證申報所得稅辦法》 as the script. -/
theorem parse_G0340009 : law_G0340009.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0]]), ((6, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《印花稅法》 as the script. -/
theorem parse_G0340091 : law_G0340091.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《資源回收再利用事業購置設備及研究支出適用投資抵減辦法》 as the script. -/
theorem parse_G0340120 : law_G0340120.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((13, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《臺灣與澳門避免航空企業雙重課稅協議互免營業稅及所得稅辦法》 as the script. -/
theorem parse_G0340152 : law_G0340152.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《關務人員人事條例》 as the script. -/
theorem parse_G0350037 : law_G0350037.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((20, 0), false, [[0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《九二一地震災區國私有土地交換作業辦法》 as the script. -/
theorem parse_G0370017 : law_G0370017.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《商業銀行設立標準》 as the script. -/
theorem parse_G0380044 : law_G0380044.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((11, 0), false, [[0, 0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《金融控股公司發起人負責人應具備資格條件負責人兼職限制及應遵行事項準則》 as the script. -/
theorem parse_G0380121 : law_G0380121.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《存款帳戶及其疑似不法或顯屬異常交易管理辦法》 as the script. -/
theorem parse_G0380199 : law_G0380199.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《金融科技發展與創新實驗條例》 as the script. -/
theorem parse_G0380254 : law_G0380254.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[0, 0, 0], [], []]), ((26, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《保險業資本適足性管理辦法》 as the script. -/
theorem parse_G0390051 : law_G0390051.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[0, 2, 2, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《金融保險業募集設立公開說明書應行記載事項準則》 as the script. -/
theorem parse_G0400028 : law_G0400028.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((13, 0), false, [[0, 0]]), ((24, 0), false, [[0, 3, 0, 0, 0, 0]]), ((25, 0), false, [[0, 0, 0, 3]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《期貨商設置標準》 as the script. -/
theorem parse_G0400105 : law_G0400105.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0], [], []]), ((18, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《證券商辦理客戶委託保管及運用其款項管理辦法》 as the script. -/
theorem parse_G0400140 : law_G0400140.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《教育部疫後就學貸款補助辦法》 as the script. -/
theorem parse_H0010069 : law_H0010069.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國民教育法》 as the script. -/
theorem parse_H0070001 : law_H0070001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[]]), ((4, 0), false, [[]]), ((5, 0), false, [[]]), ((9, 0), false, [[0, 0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公立幼兒園教保服務人員請假辦法》 as the script. -/
theorem parse_H0070052 : law_H0070052.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 2, 0], [0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《高級中等以下學校學生及教保服務機構幼兒團體保險條例》 as the script. -/
theorem parse_H0070078 : law_H0070078.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[4, 0, 0, 0, 0, 4, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《性別平等教育法》 as the script. -/
theorem parse_H0080067 : law_H0080067.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《教育人員任用條例施行細則》 as the script. -/
theorem parse_H0150018 : law_H0150018.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公立學校教職員退休資遣撫卹條例施行細則》 as the script. -/
theorem parse_H0150051 : law_H0150051.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[], []]), ((12, 0), false, [[], []]), ((14, 0), false, [[]]), ((29, 0), false, [[0, 0, 0], []]), ((34, 0), false, [[], [], [], [], [], [], []]), ((39, 0), false, [[], [], []]), ((52, 0), false, [[0, 0, 0, 0, 0]]), ((54, 0), false, [[], [], [], []]), ((100, 0), false, [[0, 0, 0, 0], [0, 0, 0], []]), ((108, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公共藝術設置辦法》 as the script. -/
theorem parse_H0170012 : law_H0170012.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《文化創意產業運用國家發展基金提撥投資管理辦法》 as the script. -/
theorem parse_H0170087 : law_H0170087.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行政執行官甄審及訓練辦法》 as the script. -/
theorem parse_I0010022 : law_I0010022.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《緩起訴處分金與認罪協商金補助款收支運用及監督管理辦法》 as the script. -/
theorem parse_I0030046 : law_I0030046.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行刑累進處遇條例》 as the script. -/
theorem parse_I0040003 : law_I0040003.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((11, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《少年矯正學校特別獎勵及加給支給辦法》 as the script. -/
theorem parse_I0040045 : law_I0040045.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《更生保護會接受政府補助及向外籌募經費管理辦法》 as the script. -/
theorem parse_I0050018 : law_I0050018.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《土石採取法》 as the script. -/
theorem parse_J0020025 : law_J0020025.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((22, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《工廠管理輔導法施行細則》 as the script. -/
theorem parse_J0030068 : law_J0030068.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((16, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《工業專用港或工業專用碼頭規劃興建經營管理辦法》 as the script. -/
theorem parse_J0030104 : law_J0030104.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《無人載具科技創新實驗條例》 as the script. -/
theorem parse_J0030147 : law_J0030147.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《營造業購置自動化設備或技術及防治污染設備或技術適用投資抵減辦法》 as the script. -/
theorem parse_J0040034 : law_J0040034.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]]), ((8, 0), false, [[0, 0], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《專利法》 as the script. -/
theorem parse_J0070007 : law_J0070007.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((36, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《商標電子申請及電子送達實施辦法》 as the script. -/
theorem parse_J0070038 : law_J0070038.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《自來水水質標準》 as the script. -/
theorem parse_J0110037 : law_J0110037.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公營事業移轉民營條例》 as the script. -/
theorem parse_J0120044 : law_J0120044.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((9, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《專業機構或技師辦理能源管理法檢查業務認可管理辦法》 as the script. -/
theorem parse_J0130035 : law_J0130035.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《地熱能發電示範獎勵辦法》 as the script. -/
theorem parse_J0130097 : law_J0130097.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中小企業研究發展支出適用投資抵減辦法》 as the script. -/
theorem parse_J0140015 : law_J0140015.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公平交易委員會組織法》 as the script. -/
theorem parse_J0150011 : law_J0150011.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((15, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《輻射防護服務相關業務管理辦法》 as the script. -/
theorem parse_J0160020 : law_J0160020.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《郵政總局軍郵總管理處組織規程》 as the script. -/
theorem parse_K0000029 : law_K0000029.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部基隆港務局港埠工程處組織條例》 as the script. -/
theorem parse_K0000065 : law_K0000065.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部基隆港務局臺北港分局組織條例》 as the script. -/
theorem parse_K0000069 : law_K0000069.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部高雄港務局棧埠管理處組織條例》 as the script. -/
theorem parse_K0000075 : law_K0000075.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部花蓮港務局棧埠管理處組織條例》 as the script. -/
theorem parse_K0000080 : law_K0000080.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國營港務股份有限公司設置條例》 as the script. -/
theorem parse_K0000145 : law_K0000145.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((12, 0), false, [[], [], [], [], [], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部花蓮港務局辦事細則》 as the script. -/
theorem parse_K0010063 : law_K0010063.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺灣鐵路管理局臺中工務段辦事細則》 as the script. -/
theorem parse_K0010093 : law_K0010093.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通部臺灣鐵路管理局臺東工務段辦事細則》 as the script. -/
theorem parse_K0010097 : law_K0010097.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《交通事業人員撫卹規則》 as the script. -/
theorem parse_K0020010 : law_K0020010.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((14, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《鐵路列車駕駛人員檢定給證管理規則》 as the script. -/
theorem parse_K0030020 : law_K0030020.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《道路交通管理處罰條例》 as the script. -/
theorem parse_K0040012 : law_K0040012.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((37, 0), false, [[0, 0, 0, 0, 0, 0, 0], [0, 0], [], [], [], [], [], []]), ((50, 0), false, [[0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《道路交通安全講習委託辦理辦法》 as the script. -/
theorem parse_K0040077 : law_K0040077.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《有線廣播電視系統工程技術管理辦法》 as the script. -/
theorem parse_K0060028 : law_K0060028.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《電信管制射頻器材審驗辦法》 as the script. -/
theorem parse_K0060036 : law_K0060036.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《電信管制射頻器材管理辦法》 as the script. -/
theorem parse_K0060048 : law_K0060048.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[2, 0], [], [], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《無線寬頻接取業務管理規則》 as the script. -/
theorem parse_K0060080 : law_K0060080.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((51, 0), false, [[]]), ((61, 0), false, [[]]), ((64, 0), false, [[]]), ((78, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《電信號碼申請及核配辦法》 as the script. -/
theorem parse_K0060119 : law_K0060119.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國家通訊傳播委員會對廣播電視事業協助播送嚴重特殊傳染性肺炎防疫訊息所受影響補貼辦法》 as the script. -/
theorem parse_K0060152 : law_K0060152.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《船舶防火構造規則》 as the script. -/
theorem parse_K0070035 : law_K0070035.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((29, 0), false, [[0, 0, 3, 2, 0, 0, 0, 0, 5, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《遊艇與動力小船駕駛管理規則》 as the script. -/
theorem parse_K0070057 : law_K0070057.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((33, 0), false, [[0, 0, 0, 0], [], [0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《民用航空法》 as the script. -/
theorem parse_K0090001 : law_K0090001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《國營航空站噪音補償金分配及使用辦法》 as the script. -/
theorem parse_K0090038 : law_K0090038.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 2, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《外籍旅客購買特定貨物申請退還營業稅實施辦法》 as the script. -/
theorem parse_K0110023 : law_K0110023.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((14, 1), false, [[], [0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《大眾捷運系統土地開發辦法》 as the script. -/
theorem parse_K0120005 : law_K0120005.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《醫療法施行細則》 as the script. -/
theorem parse_L0020023 : law_L0020023.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((30, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《醫療廢棄物共同清除處理機構管理辦法》 as the script. -/
theorem parse_L0020069 : law_L0020069.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《語言治療師法施行細則》 as the script. -/
theorem parse_L0020147 : law_L0020147.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((12, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《人體生物資料庫管理條例》 as the script. -/
theorem parse_L0020164 : law_L0020164.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0]]), ((29, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《藥事法施行細則》 as the script. -/
theorem parse_L0030002 : law_L0030002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((31, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《罕見疾病醫療照護費用補助辦法》 as the script. -/
theorem parse_L0030031 : law_L0030031.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《輸入醫療器材邊境抽查檢驗辦法》 as the script. -/
theorem parse_L0030122 : law_L0030122.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《食品與相關產品查驗登記業務委託辦法》 as the script. -/
theorem parse_L0040061 : law_L0040061.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((11, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《全民健康保險保險對象免自行負擔費用辦法》 as the script. -/
theorem parse_L0060015 : law_L0060015.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行政院農業委員會對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法》 as the script. -/
theorem parse_M0020036 : law_M0020036.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《漁船船員管理規則》 as the script. -/
theorem parse_M0050006 : law_M0050006.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《遠洋漁業條例》 as the script. -/
theorem parse_M0050051 : law_M0050051.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((31, 0), false, [[], [], []]), ((41, 0), false, [[0, 0, 0, 0, 0], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《動物保護法》 as the script. -/
theorem parse_M0060027 : law_M0060027.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((3, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《辦理政策性農業專案貸款辦法》 as the script. -/
theorem parse_M0070066 : law_M0070066.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[0, 2, 3, 2, 0], [0, 0], [0, 0], [0, 0, 0], [0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《水土保持法施行細則》 as the script. -/
theorem parse_M0110002 : law_M0110002.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((14, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《勞動基準法》 as the script. -/
theorem parse_N0030001 : law_N0030001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《高壓氣體勞工安全規則》 as the script. -/
theorem parse_N0060030 : law_N0060030.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((73, 0), false, [[]]), ((188, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《就業服務法》 as the script. -/
theorem parse_N0090001 : law_N0090001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[], [0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《外國技術人力工作資格及許可管理辦法》 as the script. -/
theorem parse_N0090064 : law_N0090064.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[0, 0], [0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《固定污染源自行或委託檢測及申報管理辦法》 as the script. -/
theorem parse_O0020054 : law_O0020054.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((33, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《溫室氣體認證機構及查驗機構管理辦法》 as the script. -/
theorem parse_O0020104 : law_O0020104.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《溫室氣體減量額度交易拍賣及移轉管理辦法》 as the script. -/
theorem parse_O0020138 : law_O0020138.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 2, 0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《水污染防治措施及檢測申報管理辦法》 as the script. -/
theorem parse_O0040054 : law_O0040054.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((49, 6), false, [[0, 5, 0, 0], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《科學園區廢棄物共同清除處理機構管理辦法》 as the script. -/
theorem parse_O0050038 : law_O0050038.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((8, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《廢乾電池回收貯存清除處理方法及設施標準》 as the script. -/
theorem parse_O0050059 : law_O0050059.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[0, 0, 0, 0, 0, 0, 4, 5, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《廣播電視法》 as the script. -/
theorem parse_P0050001 : law_P0050001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((20, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《行政院大陸委員會會議規則》 as the script. -/
theorem parse_Q0000004 : law_Q0000004.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((10, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《香港澳門居民進入臺灣地區及居留定居許可辦法》 as the script. -/
theorem parse_Q0020008 : law_Q0020008.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((22, 0), false, [[7, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《後備軍人轉任公職考試比敘條例》 as the script. -/
theorem parse_R0030060 : law_R0030060.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 1), false, [[], [], [], [], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《專門職業及技術人員高等考試社會工作師考試規則》 as the script. -/
theorem parse_R0040058 : law_R0040058.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((5, 0), false, [[2, 3, 4, 4, 2], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《公務人員任用法》 as the script. -/
theorem parse_S0020001 : law_S0020001.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((17, 0), false, [[], [0, 0], [], [], [], [0, 0], [], [], []]), ((37, 0), false, [[], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《現職公務人員改任辦法》 as the script. -/
theorem parse_S0020022 : law_S0020022.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((10, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《政府機關（構）改制行政法人隨同移轉繼續任用人員人事管理辦法》 as the script. -/
theorem parse_S0020058 : law_S0020058.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((7, 0), false, [[], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《臺灣省縣市長鄉鎮縣轄市長退職酬勞金給與辦法》 as the script. -/
theorem parse_S0030017 : law_S0030017.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((6, 0), false, [[0, 0, 0, 0, 0, 0]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中華電信股份有限公司從業人員退休撫卹及資遣辦法》 as the script. -/
theorem parse_S0080015 : law_S0080015.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((1, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《支領月退休給與之公務人員赴大陸地區長期居住改領停領及恢復退休給與處理辦法》 as the script. -/
theorem parse_S0080019 : law_S0080019.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((2, 0), false, [[], []]), ((7, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《勞工保險監理委員會現職人員轉任勞動部暨勞工保險局現職人員轉任勞動部勞工保險局、勞動部職業安全衛生署與勞動部勞動基金運用局比照改任官職等級及退撫事項辦法》 as the script. -/
theorem parse_S0080031 : law_S0080031.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((4, 0), false, [[], [0, 0], [], []])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《臺灣鐵路事業人員退休規則》 as the script. -/
theorem parse_S0080042 : law_S0080042.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((12, 0), false, [[]])] := by decide +kernel

/-- Lean reads the same paragraphs, items and sub-items from 《中央政府機關員額管理辦法》 as the script. -/
theorem parse_S0110040 : law_S0110040.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =
    [((14, 0), false, [[], [], [], [], []])] := by decide +kernel

/-- 立法院組織法 第 33-2 條：《公務人員退休法》已廢止 -/
theorem f_bff1579315 : proved .repealedLaw [(law_S0080001, .art 4 0 false)] = true := by decide +kernel

/-- 國民大會同意權行使法 第 2 條：《中華民國憲法增修條文》沒有第 13 條 -/
theorem f_77786e3834 : proved .noArticle [(law_A0000002, .art 13 0 false)] = true := by decide +kernel

/-- 國民大會同意權行使法 第 2 條：《中華民國憲法增修條文》沒有第 15 條 -/
theorem f_da7398bdca : proved .noArticle [(law_A0000002, .art 15 0 false)] = true := by decide +kernel

/-- 證人保護法 第 2 條：《公職人員選舉罷免法》第 89 條只有 1 項，沒有第 2 項 -/
theorem f_a5ae06958f : proved .noParagraph [(law_D0020010, .para 89 0 2)] = true := by decide +kernel

/-- 證人保護法 第 2 條：《公職人員選舉罷免法》沒有第 91-1 條 -/
theorem f_554ead4d61 : proved .noArticle [(law_D0020010, .art 91 1 false)] = true := by decide +kernel

/-- 民法 第 1053 條：《民法》第 1052-1 條沒有分款，沒有第 1 款 -/
theorem f_3ae6f72d51 : proved .noItem [(law_B0000001, .item 1052 1 1 1), (law_B0000001, .item 1052 1 1 1), (law_B0000001, .item 1052 1 1 1)] = true := by decide +kernel

/-- 中華民國六十年罪犯減刑條例 第 2 條：《懲治叛亂條例》已廢止 -/
theorem f_682ea3ebda : proved .repealedLaw [(law_C0000010, .art 2 0 true)] = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 3 條：《懲治叛亂條例》已廢止 -/
theorem f_460a2b99b0 : proved .repealedLaw [(law_C0000010, .para 2 0 1)] = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 3 條：《中華民國刑法》第 223 條已刪除 -/
theorem f_208dd1c62c : proved .deletedArticle [(law_C0000001, .art 223 0 false)] = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_cc5d86bd4a : proved .repealedLaw [(law_C0000005, .para 2 0 2)] = true := by decide +kernel

/-- 少年事件處理法 第 80 條：《監獄行刑法》第 39 條只有 1 項，沒有第 2 項 -/
theorem f_92310b76ef : proved .noParagraph [(law_I0040001, .para 39 0 2)] = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_8f9951667f : proved .repealedLaw [(law_C0000005, .para 2 0 1)] = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_ba8f7782ea : proved .repealedLaw [(law_C0000005, .art 2 0 false)] = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_c5471c7da3 : proved .repealedLaw [(law_C0000005, .art 6 0 true)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_c2d0d1a623 : proved .repealedLaw [(law_C0000005, .para 2 0 2)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_e521073850 : proved .repealedLaw [(law_C0000005, .art 4 0 false)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《懲治盜匪條例》已廢止 -/
theorem f_baef8569b1 : proved .repealedLaw [(law_C0000005, .art 6 0 false)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《國家總動員法》已廢止 -/
theorem f_f265435910 : proved .repealedLaw [(law_A0030024, .art 18 0 false)] = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 4 條：《懲治盜匪條例》已廢止 -/
theorem f_569e21f60f : proved .repealedLaw [(law_C0000005, .art 5 0 false)] = true := by decide +kernel

/-- 戒治處分執行條例 第 6 條：《兒童福利法》已廢止 -/
theorem f_63e1fb4220 : proved .repealedLaw [(law_D0050002, .art 17 0 false)] = true := by decide +kernel

/-- 公職人員選舉罷免法：開頭之後是「第 九 節 罷免」 -/
theorem f_b1dcc378f8 : proved .chapterNumbering [({}, .chapter [(1, 1, false), (1, 2, false), (1, 3, false), (2, 1, false), (2, 2, false), (2, 3, false), (2, 4, false), (2, 5, false), (2, 6, false), (2, 7, false), (2, 8, false), (1, 4, false)] (2, 9, false))] = true := by decide +kernel

/-- 土地法 第 120 條：《民法》第 846 條已刪除 -/
theorem f_035879eb32 : proved .deletedArticle [(law_B0000001, .art 846 0 false)] = true := by decide +kernel

/-- 總統副總統選舉罷免法（新 84.08.09 制定）：開頭之後是「第 九 節 罷免」 -/
theorem f_40d5dd589d : proved .chapterNumbering [({}, .chapter [(1, 1, false), (1, 2, false), (1, 3, false), (2, 1, false), (2, 2, false), (2, 3, false), (2, 4, false), (2, 5, false), (2, 6, false), (2, 7, false), (2, 8, false), (1, 4, false)] (2, 9, false))] = true := by decide +kernel

/-- 關務人員人事條例 第 5 條：《公務人員任用法》第 17 條第 3 項沒有分款，沒有第 1 款 -/
theorem f_e08a53aa7f : proved .noItem [(law_S0020001, .item 17 0 3 1)] = true := by decide +kernel

/-- 票據法 第 142 條：《中華民國刑法》第 56 條已刪除 -/
theorem f_b958b30569 : proved .deletedArticle [(law_C0000001, .art 56 0 false)] = true := by decide +kernel

/-- 信用合作社法 第 33 條：《公司法》第 420 條已刪除 -/
theorem f_48deee9d92 : proved .deletedArticle [(law_J0080001, .art 420 0 false)] = true := by decide +kernel

/-- 金融控股公司法 第 24 條：《公司法》第 163 條只有 1 項，沒有第 2 項 -/
theorem f_e8d9956ecf : proved .noParagraph [(law_J0080001, .para 163 0 2)] = true := by decide +kernel

/-- 行政院金融重建基金設置及管理條例 第 4 條：《存款保險條例》第 17 條只有 1 項，沒有第 2 項 -/
theorem f_70f78aaa2a : proved .noParagraph [(law_G0380039, .para 17 0 2)] = true := by decide +kernel

/-- 證券交易法 第 28-3 條：《公司法》第 156 條只有 5 項，沒有第 7 項 -/
theorem f_493e8afa23 : proved .noParagraph [(law_J0080001, .para 156 0 7)] = true := by decide +kernel

/-- 證券交易法 第 43 條：《公司法》第 176 條已刪除 -/
theorem f_9a75a682bf : proved .deletedArticle [(law_J0080001, .art 176 0 false)] = true := by decide +kernel

/-- 去氧核醣核酸採樣條例 第 5 條：《中華民國刑法》第 189 條只有 4 項，沒有第 5 項 -/
theorem f_450e22cae4 : proved .noParagraph [(law_C0000001, .para 189 0 5), (law_D0080186, .para 189 0 5)] = true := by decide +kernel

/-- 少年矯正學校設置及教育實施通則 第 1 條：《監獄行刑法》第 3 條只有 2 項，沒有第 4 項 -/
theorem f_a97a8693ad : proved .noParagraph [(law_I0040001, .para 3 0 4)] = true := by decide +kernel

/-- 電業法 第 75 條：《電業法》第 75 條只有 1 項，沒有第 3 項 -/
theorem f_dffc0256c9 : proved .noParagraph [(law_J0030011, .para 75 0 3)] = true := by decide +kernel

/-- 專利審查官資格條例 第 1 條：《專利法》第 36 條只有 1 項，沒有第 2 項 -/
theorem f_7098996dc7 : proved .noParagraph [(law_J0070007, .para 36 0 2)] = true := by decide +kernel

/-- 著作權法 第 82 條：《著作權法》第 47 條只有 3 項，沒有第 4 項 -/
theorem f_59fe954da3 : proved .noParagraph [(law_J0070017, .para 47 0 4)] = true := by decide +kernel

/-- 交通部公路總局組織法 第 1 條：《交通部組織法》沒有第 11 條 -/
theorem f_2d8cabfafc : proved .noArticle [(law_K0000001, .art 11 0 false)] = true := by decide +kernel

/-- 交通部基隆港務局船舶管理所組織條例 第 1 條：《交通部基隆港務局組織條例》已廢止 -/
theorem f_29fbe464eb : proved .repealedLaw [(law_K0000063, .art 15 0 false)] = true := by decide +kernel

/-- 交通部臺中港務局港埠工程處組織條例 第 1 條：《交通部臺中港務局組織條例》已廢止 -/
theorem f_795bfbdce6 : proved .repealedLaw [(law_K0000070, .art 15 0 false)] = true := by decide +kernel

/-- 交通部高雄港務局各地辦事處組織通則 第 1 條：《交通部高雄港務局組織條例》已廢止 -/
theorem f_5b4e2a1e23 : proved .repealedLaw [(law_K0000074, .art 15 0 false)] = true := by decide +kernel

/-- 交通部高雄港務局港埠工程處組織條例 第 1 條：《交通部高雄港務局組織條例》已廢止 -/
theorem f_7b27458aa6 : proved .repealedLaw [(law_K0000074, .art 15 0 false)] = true := by decide +kernel

/-- 廣播電視法 第 42 條：《廣播電視法》第 20 條已刪除 -/
theorem f_bfe4d6eb5d : proved .deletedArticle [(law_P0050001, .art 20 0 false)] = true := by decide +kernel

/-- 金融資產證券化條例 第 61 條：《金融資產證券化條例》第 61 條只有 1 項，沒有第 2 項 -/
theorem f_beb09ea1a4 : proved .noParagraph [(law_G0380122, .para 61 0 2)] = true := by decide +kernel

/-- 土石採取法 第 22 條：《土石採取法》第 22 條只有 3 款，沒有第 4 款 -/
theorem f_408289392a : proved .noItem [(law_J0020025, .item 22 0 1 4), (law_J0020025, .item 22 0 1 4)] = true := by decide +kernel

/-- 政務人員退職撫卹條例 第 23 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem f_f173f3a6ac : proved .repealedLaw [(law_S0080004, .para 17 0 5)] = true := by decide +kernel

/-- 中華民國九十六年罪犯減刑條例 第 3 條：《公職人員選舉罷免法》沒有第 87-1 條 -/
theorem f_582d0f1f7a : proved .noArticle [(law_D0020010, .art 87 1 false)] = true := by decide +kernel

/-- 中華民國九十六年罪犯減刑條例 第 3 條：《公職人員選舉罷免法》第 89 條只有 1 項，沒有第 2 項 -/
theorem f_694956790e : proved .noParagraph [(law_D0020010, .para 89 0 2)] = true := by decide +kernel

/-- 中華民國九十六年罪犯減刑條例 第 3 條：《公職人員選舉罷免法》沒有第 90-2 條 -/
theorem f_d55afff064 : proved .noArticle [(law_D0020010, .para 90 2 1)] = true := by decide +kernel

/-- 牙體技術師法 第 56 條：前2項，但前面沒有 -/
theorem f_25dccb33bb : proved .noPrevious [({}, .prev 2 2)] = true := by decide +kernel

/-- 人體生物資料庫管理條例 第 25 條：《人體生物資料庫管理條例》第 29 條已刪除 -/
theorem f_90fbeef00b : proved .deletedArticle [(law_L0020164, .art 29 0 false)] = true := by decide +kernel

/-- 幼兒教育及照顧法 第 25 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_69f6e59a80 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 幼兒教育及照顧法 第 25 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_f35d238ae1 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 幼兒教育及照顧法 第 25 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_72572f2505 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 公立高級中等以下學校委託私人辦理實驗教育條例 第 5 條：《國民教育法》第 4 條只有 1 項，沒有第 2 項 -/
theorem f_d487dfcaf5 : proved .noParagraph [(law_H0070001, .para 4 0 2)] = true := by decide +kernel

/-- 資恐防制法 第 8 條：《中華民國刑法》第 183 條只有 3 項，沒有第 4 項 -/
theorem f_eb833186ca : proved .noParagraph [(law_C0000001, .para 183 0 4), (law_I0030047, .para 183 0 4)] = true := by decide +kernel

/-- 教保服務人員條例 第 14 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_7eede516ec : proved .noArticle [(law_H0080067, .item 27 1 1 1)] = true := by decide +kernel

/-- 教保服務人員條例 第 14 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_6bf3fd0e16 : proved .noArticle [(law_H0080067, .item 27 1 1 2)] = true := by decide +kernel

/-- 金融科技發展與創新實驗條例 第 26 條：《電子票證發行管理條例》已廢止 -/
theorem f_b8c1a2580c : proved .repealedLaw [(law_G0380207, .art 30 0 false)] = true := by decide +kernel

/-- 金融科技發展與創新實驗條例 第 26 條：《電子票證發行管理條例》已廢止 -/
theorem f_7060f32bc0 : proved .repealedLaw [(law_G0380207, .para 30 0 2)] = true := by decide +kernel

/-- 國防產業發展條例 第 6 條：《國家安全法》沒有第 5-1 條 -/
theorem f_b5d83758a9 : proved .noArticle [(law_A0030028, .para 5 1 1)] = true := by decide +kernel

/-- 國民大會創制複決兩權行使辦法 第 1 條：《國民大會創制複決兩權行使辦法》第 1 條只有 2 項，沒有第 4 項 -/
theorem f_70d41b0dcc : proved .noParagraph [(law_A0020015, .para 1 0 4)] = true := by decide +kernel

/-- 國民大會補選副總統辦法 第 1 條：《中華民國憲法增修條文》第 1 條只有 2 項，沒有第 3 項 -/
theorem f_557ea4e77a : proved .noParagraph [(law_A0000002, .item 1 0 3 1)] = true := by decide +kernel

/-- 國民大會議決總統副總統彈劾案辦法 第 1 條：《中華民國憲法增修條文》第 1 條只有 2 項，沒有第 8 項 -/
theorem f_4262c60f62 : proved .noParagraph [(law_A0000002, .para 1 0 8)] = true := by decide +kernel

/-- 各級行政法院法官在職訓練及職前訓練辦法 第 1 條：《行政法院組織法》第 17 條已刪除 -/
theorem f_28c5bca4dc : proved .deletedArticle [(law_A0010055, .art 17 0 false)] = true := by decide +kernel

/-- 各級行政法院法官在職訓練及職前訓練辦法 第 1 條：《行政法院組織法》第 18 條已刪除 -/
theorem f_dba09cac9e : proved .deletedArticle [(law_A0010055, .para 18 0 2)] = true := by decide +kernel

/-- 提存法施行細則 第 30 條：《提存法施行細則》第 30 條第 1 項只有 4 款，沒有第 6 款 -/
theorem f_fcd8d6d8a9 : proved .noItem [(law_B0010013, .item 30 0 1 6), (law_B0010013, .item 30 0 1 6), (law_B0010013, .item 30 0 2 6), (law_B0010013, .item 30 0 3 6)] = true := by decide +kernel

/-- 少年事件處理法施行細則 第 10 條：《少年事件處理法》第 85-1 條已刪除 -/
theorem f_3fcee53a8b : proved .deletedArticle [(law_C0010011, .para 85 1 1)] = true := by decide +kernel

/-- 公職人員選舉罷免法施行細則 第 22 條：《公職人員選舉罷免法施行細則》第 22 條只有 4 款，沒有第 5 款 -/
theorem f_bad9a89694 : proved .noItem [(law_D0020011, .item 22 0 1 5), (law_D0020011, .item 22 0 1 5)] = true := by decide +kernel

/-- 服兵役役男家屬生活扶助實施辦法 第 2 條：《服兵役役男家屬生活扶助實施辦法》第 2 條第 2 項只有 3 款，沒有第 4 款 -/
theorem f_b3e13634e9 : proved .noItem [(law_D0040032, .item 2 0 2 4), (law_D0040032, .item 2 0 1 4), (law_D0040032, .item 2 0 2 4), (law_D0040032, .item 2 0 3 4), (law_D0040032, .item 2 0 4 4)] = true := by decide +kernel

/-- 市地重劃實施辦法 第 49 條：《市地重劃實施辦法》沒有第 92 條 -/
theorem f_59d5678b13 : proved .noArticle [(law_D0060011, .art 92 0 false), (law_D0060009, .art 92 0 false)] = true := by decide +kernel

/-- 金門馬祖東沙南沙地區土地歸還或取得所有權登記審查辦法 第 4 條：《金門馬祖東沙南沙地區安全及輔導條例》已廢止 -/
theorem f_3a93d0891b : proved .repealedLaw [(law_F0070011, .art 14 1 false)] = true := by decide +kernel

/-- 金門馬祖東沙南沙地區土地歸還或取得所有權登記審查辦法 第 8 條：《金門馬祖東沙南沙地區安全及輔導條例》已廢止 -/
theorem f_11d9132d48 : proved .repealedLaw [(law_F0070011, .art 14 1 false)] = true := by decide +kernel

/-- 國家公園區域內礦業案件處理準則 第 9 條：《礦業法》第 81 條只有 1 項，沒有第 3 項 -/
theorem f_69a44cda68 : proved .noParagraph [(law_J0020001, .para 81 0 3)] = true := by decide +kernel

/-- 建築技術規則建築設計施工編 第 114 條：《建築技術規則建築設計施工編》第 114 條只有 2 款，沒有第 4 款 -/
theorem f_f0c34042ab : proved .noItem [(law_D0070115, .item 114 0 1 4), (law_D0070115, .item 114 0 1 4)] = true := by decide +kernel

/-- 建築技術規則建築設計施工編 第 297 條：《建築技術規則建築設計施工編》第 174 條已刪除 -/
theorem f_cbd7218c43 : proved .deletedArticle [(law_D0070115, .art 174 0 false)] = true := by decide +kernel

/-- 違反社會秩序維護法案件處理辦法 第 6 條：《中華民國刑法》第 38 條第 1 項沒有分款，沒有第 1 款 -/
theorem f_ae0591caad : proved .noItem [(law_C0000001, .item 38 0 1 1)] = true := by decide +kernel

/-- 公共危險物品及可燃性高壓氣體製造儲存處理場所設置標準暨安全管理辦法 第 24 條：《公共危險物品及可燃性高壓氣體製造儲存處理場所設置標準暨安全管理辦法》第 24 條第 1 項只有 5 款，沒有第 13 款 -/
theorem f_f7116856b2 : proved .noItem [(law_D0120025, .item 24 0 1 13), (law_D0120001, .item 21 0 1 13), (law_D0120025, .item 24 0 1 13), (law_D0120025, .item 24 0 2 13)] = true := by decide +kernel

/-- 各類場所消防安全設備設置標準 第 19 條：《各類場所消防安全設備設置標準》第 19 條第 1 項第 1 款沒有分目，沒有第 5 目 -/
theorem f_f303aee8bc : proved .noSubitem [(law_D0120029, .sub 19 0 1 1 5), (law_D0120001, .sub 12 0 1 1 5)] = true := by decide +kernel

/-- 軍人一次卹金增發基數標準 第 2 條：《軍人撫卹條例》第 18 條沒有分款，沒有第 2 款 -/
theorem f_0cc6539712 : proved .noItem [(law_F0050003, .item 18 0 1 2)] = true := by decide +kernel

/-- 軍人一次卹金增發基數標準 第 4 條：《軍人撫卹條例》第 18 條沒有分款，沒有第 1 款 -/
theorem f_ae0d8e27ca : proved .noItem [(law_F0050003, .item 18 0 1 1)] = true := by decide +kernel

/-- 國軍退除役官兵申請管制限制之事業或營業執照暨承銷公營機構代銷品實施辦法 第 1 條：《國軍退除役官兵輔導條例》第 24 條已刪除 -/
theorem f_abca477557 : proved .deletedArticle [(law_F0150001, .art 24 0 false)] = true := by decide +kernel

/-- 稅務違章案件減免處罰標準 第 3-1 條：《土地法》第 30 條已刪除 -/
theorem f_b020366d85 : proved .deletedArticle [(law_D0060001, .art 30 0 false)] = true := by decide +kernel

/-- 營利事業所得稅查核準則 第 114 條：《所得稅法》第 66-9 條第 2 項只有 8 款，沒有第 10 款 -/
theorem f_636b710d14 : proved .noItem [(law_G0340003, .item 66 9 2 10)] = true := by decide +kernel

/-- 船員國外回航或調岸攜帶自用行李物品進口辦法 第 4 條：前2項，但前面沒有 -/
theorem f_41604d7ede : proved .noPrevious [({}, .prev 2 2)] = true := by decide +kernel

/-- 外國金融機構與本國金融機構合併概括承受或概括讓與辦法 第 1 條：《金融機構合併法》沒有第 18 條 -/
theorem f_9f8654b834 : proved .noArticle [(law_G0380098, .art 18 0 false)] = true := by decide +kernel

/-- 財政部所屬公營事業移轉民營從業人員權益補償辦法 第 2 條：《財政部所屬公營事業移轉民營從業人員權益補償辦法》沒有第 12 條 -/
theorem f_4cbbe974f8 : proved .noArticle [(law_G0390015, .art 12 0 false)] = true := by decide +kernel

/-- 保險業辦理國外投資管理辦法 第 13-3 條：《保險業辦理國外投資管理辦法》第 13-3 條只有 1 項，沒有第 9 項 -/
theorem f_dfde74ce36 : proved .noParagraph [(law_G0390020, .para 13 3 9)] = true := by decide +kernel

/-- 公有山坡地放領辦法 第 7 條：《農業發展條例》第 11 條已刪除 -/
theorem f_6d0c3b9e75 : proved .deletedArticle [(law_M0020001, .para 11 0 1)] = true := by decide +kernel

/-- 九二一地震災區國私有土地交換作業辦法 第 13 條：《九二一震災重建暫行條例》已廢止 -/
theorem f_c3984ecaa9 : proved .repealedLaw [(law_A0030110, .art 36 0 false)] = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 13 條：《保險公司設立標準》已廢止 -/
theorem f_ae83f6db83 : proved .repealedLaw [(law_G0390013, .art 12 0 false)] = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 24 條：《保險公司設立標準》已廢止 -/
theorem f_0bf08c225f : proved .repealedLaw [(law_G0390013, .item 11 0 1 11)] = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 25 條：《保險業管理辦法》已廢止 -/
theorem f_2e77ed3cf7 : proved .repealedLaw [(law_G0390004, .art 14 0 false)] = true := by decide +kernel

/-- 證券商管理規則 第 25 條：《證券交易法》第 36 條第 2 項沒有分款，沒有第 2 款 -/
theorem f_6cf18fb894 : proved .noItem [(law_G0400001, .item 36 0 2 2)] = true := by decide +kernel

/-- 九二一地震災區歷史建築補助獎勵辦法 第 1 條：《九二一震災重建暫行條例》已廢止 -/
theorem f_07f18de564 : proved .repealedLaw [(law_A0030110, .para 29 1 2)] = true := by decide +kernel

/-- 九二一地震災區公有歷史建築管理維護辦法 第 1 條：《九二一震災重建暫行條例》已廢止 -/
theorem f_953334ea47 : proved .repealedLaw [(law_A0030110, .para 29 1 2)] = true := by decide +kernel

/-- 行政執行官甄審及訓練辦法 第 3 條：《法務部行政執行署組織條例》已廢止 -/
theorem f_cbcaec682f : proved .repealedLaw [(law_I0000016, .para 14 0 1)] = true := by decide +kernel

/-- 律師職前訓練規則 第 9 條：《律師法》第 3 條第 2 項只有 2 款，沒有第 4 款 -/
theorem f_cb852b5657 : proved .noItem [(law_I0020006, .item 3 0 2 4)] = true := by decide +kernel

/-- 仲裁機構組織與調解程序及費用規則 第 52 條：《民事訴訟費用法》已廢止 -/
theorem f_87b374dbe1 : proved .repealedLaw [(law_B0010003, .art 7 0 true)] = true := by decide +kernel

/-- 保安處分累進處遇規程 第 14 條：《竊盜犯贓物犯保安處分條例》已廢止 -/
theorem f_6c17702389 : proved .repealedLaw [(law_I0030004, .art 5 0 false)] = true := by decide +kernel

/-- 醫院電腦處理個人資料登記管理辦法 第 1 條：《個人資料保護法》第 20 條只有 3 項，沒有第 5 項 -/
theorem f_eaff230bd3 : proved .noParagraph [(law_I0050021, .para 20 0 5)] = true := by decide +kernel

/-- 臺灣省自來水股份有限公司暫行組織規程（新 90.03.14 訂定） 第 1 條：《臺灣省政府功能業務與組織調整暫行條例》已廢止 -/
theorem f_c820e8e9d9 : proved .repealedLaw [(law_A0040012, .para 5 0 2)] = true := by decide +kernel

/-- 用戶用電設備裝置規則 第 543 條：《用戶用電設備裝置規則》第 537 條第 1 項沒有分款，沒有第 3 款 -/
theorem f_064c50b228 : proved .noItem [(law_J0030018, .item 537 0 1 3), (law_J0030011, .item 537 0 1 3)] = true := by decide +kernel

/-- 公營事業移轉民營條例施行細則 第 19 條：《公務人員撫卹法》已廢止 -/
theorem f_76170be525 : proved .repealedLaw [(law_S0090001, .para 9 0 2)] = true := by decide +kernel

/-- 營造業購置自動化設備或技術及防治污染設備或技術適用投資抵減辦法 第 1 條：《促進產業升級條例》已廢止 -/
theorem f_f8e48d91b4 : proved .repealedLaw [(law_J0040016, .para 6 0 4)] = true := by decide +kernel

/-- 鹽務人事規則 第 30 條：《鹽務人事規則》第 30 條只有 2 項，沒有第 4 項 -/
theorem f_0672151784 : proved .noParagraph [(law_J0120023, .para 30 0 4)] = true := by decide +kernel

/-- 經濟部所屬事業移轉民營從業人員權益補償辦法 第 3 條：《經濟部所屬事業移轉民營從業人員權益補償辦法》沒有第 17 條 -/
theorem f_5042ee642f : proved .noArticle [(law_J0120029, .art 17 0 false)] = true := by decide +kernel

/-- 交通部所屬公營事業移轉民營從業人員權益補償辦法 第 3 條：《交通部所屬公營事業移轉民營從業人員權益補償辦法》沒有第 17 條 -/
theorem f_69c8cdfa10 : proved .noArticle [(law_K0020017, .art 17 0 false)] = true := by decide +kernel

/-- 汽車運輸業管理規則 第 90 條：《公路法》沒有第 89 條 -/
theorem f_7edc6d1a0b : proved .noArticle [(law_K0040001, .art 89 0 true)] = true := by decide +kernel

/-- 道路交通安全規則 第 75 條：《道路交通管理處罰條例》第 50 條只有 1 項，沒有第 6 項 -/
theorem f_101588ac3e : proved .noParagraph [(law_K0040012, .item 50 0 6 2), (law_K0040013, .item 50 0 6 2)] = true := by decide +kernel

/-- 電視增力機變頻機及社區共同天線電視設備設立辦法 第 5 條：《電視增力機變頻機及社區共同天線電視設備設立辦法》第 5 條只有 5 項，沒有第 7 項 -/
theorem f_9a188898f4 : proved .noParagraph [(law_K0060016, .para 5 0 7)] = true := by decide +kernel

/-- 電信事業網路互連管理辦法 第 2 條：《平等接取服務管理辦法》已廢止 -/
theorem f_143853c243 : proved .repealedLaw [(law_K0060065, .para 2 0 1)] = true := by decide +kernel

/-- 船舶設備規則 第 206 條：前項，但前面沒有 -/
theorem f_317bf58116 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 船舶防火構造規則 第 20 條：前項，但前面沒有 -/
theorem f_73eaa6723d : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 液化氣體船構造與設備規則 第 24 條：《船舶法》第 3 條只有 14 款，沒有第 35 款 -/
theorem f_317f91b8f6 : proved .noItem [(law_K0070004, .sub 3 0 1 35 5), (law_K0070038, .sub 3 0 1 35 5)] = true := by decide +kernel

/-- 小船檢查丈量規則 第 36 條：前項，但前面沒有 -/
theorem f_eaa291cc93 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 行政院衛生署緊急醫療救護諮詢委員會組織規程 第 1 條：《緊急醫療救護法》第 7 條只有 1 項，沒有第 2 項 -/
theorem f_2ad57a3498 : proved .noParagraph [(law_L0020045, .para 7 0 2)] = true := by decide +kernel

/-- 全民健康保險保險對象免自行負擔費用辦法 第 3 條：《全民健康保險保險對象免自行負擔費用辦法》第 3 條只有 3 項，沒有第 6 項 -/
theorem f_bd465583d8 : proved .noParagraph [(law_L0060015, .para 3 0 6)] = true := by decide +kernel

/-- 山坡地保育利用條例施行細則 第 6 條：《水土保持法施行細則》第 14 條已刪除 -/
theorem f_b24e5a1ac1 : proved .deletedArticle [(law_M0110002, .art 14 0 false)] = true := by decide +kernel

/-- 異常氣壓危害預防標準 第 74 條：前項，但前面沒有 -/
theorem f_fd5d732154 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 環境部資源回收費率審議委員會設置辦法 第 1 條：《廢棄物清理法》第 16 條只有 3 項，沒有第 5 項 -/
theorem f_eac8cbd34c : proved .noParagraph [(law_O0050001, .para 16 0 5)] = true := by decide +kernel

/-- 有線電視節目播送系統管理辦法 第 1 條：《有線廣播電視法》第 72 條只有 2 項，沒有第 3 項 -/
theorem f_bad6aa26d3 : proved .noParagraph [(law_P0050008, .para 72 0 3)] = true := by decide +kernel

/-- 香港澳門居民進入臺灣地區及居留定居許可辦法 第 22 條：《香港澳門居民進入臺灣地區及居留定居許可辦法》第 22 條第 2 項第 1 款沒有分目，沒有第 1 目 -/
theorem f_86d7a23818 : proved .noSubitem [(law_Q0020008, .sub 22 0 2 1 1)] = true := by decide +kernel

/-- 臺灣地區與大陸地區貿易許可辦法 第 9 條：《臺灣地區與大陸地區貿易許可辦法》第 9 條第 1 項只有 2 款，沒有第 4 款 -/
theorem f_522b8a67df : proved .noItem [(law_Q0040002, .item 9 0 1 4), (law_Q0010001, .item 7 0 1 4), (law_Q0010001, .item 7 0 1 4), (law_Q0040002, .item 9 0 1 4), (law_Q0040002, .item 9 0 2 4), (law_Q0040002, .item 9 0 3 4)] = true := by decide +kernel

/-- 專門職業及技術人員高等考試民間之公證人考試規則 第 6 條：目的編號是 3、4、5、6、7、8 -/
theorem f_a4ca7a517c : proved .itemNumbering [(law_R0040042, .subLabels 6 0 1 2)] = true := by decide +kernel

/-- 交通事業人員員級晉升高員級資位訓練辦法 第 19 條：《交通事業人員員級晉升高員級資位訓練辦法》第 19 條第 2 項只有 3 款，沒有第 5 款 -/
theorem f_67e02064b8 : proved .noItem [(law_S0020040, .item 19 0 2 5), (law_S0020009, .item 13 0 1 5), (law_S0020040, .item 19 0 1 5), (law_S0020040, .item 19 0 2 5), (law_S0020040, .item 19 0 3 5)] = true := by decide +kernel

/-- 警佐警察人員晉升警正官等訓練辦法 第 19 條：《警佐警察人員晉升警正官等訓練辦法》第 19 條第 2 項只有 3 款，沒有第 4 款 -/
theorem f_02ece6d89a : proved .noItem [(law_S0020041, .item 19 0 2 4), (law_S0020005, .item 13 0 1 4), (law_S0020041, .item 19 0 1 4), (law_S0020041, .item 19 0 2 4), (law_S0020041, .item 19 0 3 4)] = true := by decide +kernel

/-- 警佐警察人員晉升警正官等訓練辦法 第 19 條：《警佐警察人員晉升警正官等訓練辦法》第 19 條第 2 項只有 3 款，沒有第 8 款 -/
theorem f_41b38a81bb : proved .noItem [(law_S0020041, .item 19 0 2 8), (law_S0020005, .item 13 0 1 8), (law_S0020041, .item 19 0 1 8), (law_S0020041, .item 19 0 2 8), (law_S0020041, .item 19 0 3 8)] = true := by decide +kernel

/-- 公務人員考績法施行細則 第 15 條：《公務人員考績法》第 12 條第 1 項沒有分款，沒有第 1 款 -/
theorem f_d724bdc520 : proved .noItem [(law_S0040001, .item 12 0 1 1)] = true := by decide +kernel

/-- 中華電信股份有限公司從業人員退休撫卹及資遣辦法 第 16 條：《中華電信股份有限公司條例》已廢止 -/
theorem f_29dac6b22c : proved .repealedLaw [(law_K0000053, .para 12 0 2)] = true := by decide +kernel

/-- 金門馬祖東沙南沙地區無法發還土地地價補償辦法 第 2 條：《金門馬祖東沙南沙地區安全及輔導條例》已廢止 -/
theorem f_1386649d71 : proved .repealedLaw [(law_F0070011, .art 14 1 false), (law_A0030121, .art 14 1 false), (law_A0030132, .art 14 1 false)] = true := by decide +kernel

/-- 證券投資人及期貨交易人保護機構調處委員會組織及調處辦法 第 8 條：《律師法》第 44 條沒有分款，沒有第 3 款 -/
theorem f_ceb6c009b1 : proved .noItem [(law_I0020006, .item 44 0 1 3)] = true := by decide +kernel

/-- 輻射防護服務相關業務管理辦法 第 8 條：《輻射防護服務相關業務管理辦法》第 8 條只有 3 款，沒有第 5 款 -/
theorem f_db3f5f3bbb : proved .noItem [(law_J0160020, .item 8 0 1 5), (law_J0160009, .item 3 0 1 5), (law_J0160020, .item 8 0 1 5)] = true := by decide +kernel

/-- 公私場所固定污染源空氣污染物排放量申報管理辦法 第 9 條：《空氣污染防制法》第 3 條只有 1 項，沒有第 3 項 -/
theorem f_c0b2b2184d : proved .noParagraph [(law_O0020001, .para 3 0 3), (law_O0020066, .para 3 0 3)] = true := by decide +kernel

/-- 高雄港國內航線或港區工程用之中華民國船舶不適用強制引水辦法 第 5 條：《引水法》第 6 條第 1 項只有 4 款，沒有第 6 款 -/
theorem f_8dd76acf50 : proved .noItem [(law_K0070028, .item 6 0 1 6)] = true := by decide +kernel

/-- 外國人從事就業服務法第四十六條第一項第八款至第十款工作資格及審查標準：第 8 章之後是「第 十一 章之一 多元陪伴照顧服務工作」 -/
theorem f_d895c21a4b : proved .chapterNumbering [({}, .chapter [(1, 1, false), (1, 2, false), (1, 3, false), (1, 4, false), (1, 5, false), (1, 6, false), (1, 7, false), (1, 8, false)] (1, 11, true))] = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 6 條：《政務人員退職酬勞金給與條例施行細則》已廢止 -/
theorem f_6d6acf9c7e : proved .repealedLaw [(law_S0080005, .art 15 0 false)] = true := by decide +kernel

/-- 交通部臺中港務局船舶機械修造工廠辦事細則 第 5 條：款的編號是 2、3、4、5、6、7、8、9、10、11、12、13 -/
theorem f_fc046a65df : proved .itemNumbering [(law_K0010057, .itemLabels 5 0 1)] = true := by decide +kernel

/-- 金融交易監視管理辦法 第 3 條：《金融監督管理委員會組織法》沒有第 25 條 -/
theorem f_bd5b184984 : proved .noArticle [(law_G0300035, .art 25 0 false)] = true := by decide +kernel

/-- 營利事業投資電影片製作業製作國產電影片投資抵減辦法 第 3 條：《電影法》沒有第 39-1 條 -/
theorem f_aa24329ada : proved .noArticle [(law_P0040002, .art 39 1 false)] = true := by decide +kernel

/-- 營利事業投資電影片製作業製作國產電影片投資抵減辦法 第 5 條：《電影法》第 2 條只有 1 項，沒有第 2 項 -/
theorem f_dda867a3a7 : proved .noParagraph [(law_P0040002, .para 2 0 2)] = true := by decide +kernel

/-- 勞工退休金條例施行細則 第 37 條：《勞工退休金條例施行細則》第 37 條第 1 項沒有分款，沒有第 3 款 -/
theorem f_04f974f574 : proved .noItem [(law_N0030021, .item 37 0 1 3), (law_N0030021, .item 37 0 1 3), (law_N0030021, .item 37 0 2 3), (law_N0030021, .item 37 0 3 3)] = true := by decide +kernel

/-- 各級學校專任運動教練聘任管理辦法 第 23 條：《高級中等以下學校教師解聘不續聘停聘或資遣辦法》第 13 條第 1 項沒有分款，沒有第 2 款 -/
theorem f_8d983b5bbe : proved .noItem [(law_H0060087, .item 13 0 1 2)] = true := by decide +kernel

/-- 專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則 第 6 條：《專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則》第 6 條第 1 項沒有分款，沒有第 4 款 -/
theorem f_4ccec41b32 : proved .noItem [(law_R0040065, .item 6 0 1 4), (law_R0040065, .item 6 0 1 4), (law_R0040065, .item 6 0 2 4), (law_R0040065, .item 6 0 3 4)] = true := by decide +kernel

/-- 專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則 第 6 條：《專門職業及技術人員高等考試醫師牙醫師中醫師藥師考試分階段考試規則》第 6 條第 1 項沒有分款，沒有第 1 款 -/
theorem f_87e3bfdd75 : proved .noItem [(law_R0040065, .item 6 0 1 1), (law_R0040065, .item 6 0 1 1), (law_R0040065, .item 6 0 2 1), (law_R0040065, .item 6 0 3 1)] = true := by decide +kernel

/-- 證券交易法第一百五十七條之一第五項及第六項重大消息範圍及其公開方式管理辦法 第 3 條：《會計師查核簽證財務報表規則（90.12.19訂定）》沒有第 2-1 條 -/
theorem f_de35cd4545 : proved .noArticle [(law_J0080023, .para 2 1 2)] = true := by decide +kernel

/-- 所得基本稅額條例施行細則 第 10 條：《所得基本稅額條例施行細則》第 10 條第 2 項只有 3 款，沒有第 10 款 -/
theorem f_42f7b75b13 : proved .noItem [(law_G0340116, .item 10 0 2 10), (law_G0340116, .item 10 0 1 10), (law_G0340116, .item 10 0 2 10)] = true := by decide +kernel

/-- 資源回收再利用事業購置設備及研究支出適用投資抵減辦法 第 13 條：《促進產業升級條例》已廢止 -/
theorem f_dd017b739c : proved .repealedLaw [(law_J0040016, .art 7 0 false)] = true := by decide +kernel

/-- 消費者債務清理條例施行細則 第 4 條：《消費者債務清理條例施行細則》第 4 條只有 1 項，沒有第 2 項 -/
theorem f_8303e64578 : proved .noParagraph [(law_B0010045, .para 4 0 2)] = true := by decide +kernel

/-- 警正警察人員晉升警監官等訓練辦法 第 19 條：《警正警察人員晉升警監官等訓練辦法》第 19 條第 2 項只有 3 款，沒有第 7 款 -/
theorem f_551b03d0fe : proved .noItem [(law_S0020056, .item 19 0 2 7), (law_S0020005, .item 13 0 1 7), (law_S0020056, .item 19 0 1 7), (law_S0020056, .item 19 0 2 7), (law_S0020056, .item 19 0 3 7)] = true := by decide +kernel

/-- 內政部移民署實施面談辦法 第 3 條：《內政部移民署實施面談辦法》第 3 條只有 1 項，沒有第 2 項 -/
theorem f_2efe876b43 : proved .noParagraph [(law_D0080171, .para 3 0 2)] = true := by decide +kernel

/-- 私立高級中等以下學校外國課程部班設立辦法 第 9 條：《外國學生來臺就學辦法》第 19 條只有 2 項，沒有第 4 項 -/
theorem f_36a5cbb2b5 : proved .noParagraph [(law_H0110001, .para 19 0 4)] = true := by decide +kernel

/-- 各級行政法院與智慧財產及商業法院法官助理遴聘訓練業務管理及考核辦法 第 1 條：《行政法院組織法》第 10 條只有 6 項，沒有第 9 項 -/
theorem f_9a1b7fbe8f : proved .noParagraph [(law_A0010055, .para 10 0 9)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_3b03844ad1 : proved .repealedLaw [(law_A0030237, .para 20 0 6)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_85deedf66b : proved .repealedLaw [(law_A0030237, .para 20 0 3)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_b704bef3d2 : proved .repealedLaw [(law_A0030237, .para 20 0 3)] = true := by decide +kernel

/-- 莫拉克颱風災區配合限期搬遷之遷居者或房屋拆遷戶補助辦法 第 3 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_6987e4cf4c : proved .repealedLaw [(law_A0030237, .para 20 0 6)] = true := by decide +kernel

/-- 金融機構承受災區放款擔保品全部毀損或滅失補助辦法 第 2 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_abed18ce76 : proved .repealedLaw [(law_A0030237, .art 18 0 false)] = true := by decide +kernel

/-- 金融機構承受災區放款擔保品全部毀損或滅失補助辦法 第 6 條：《莫拉克颱風災後重建特別條例》已廢止 -/
theorem f_b8483d4bd6 : proved .repealedLaw [(law_A0030237, .para 7 0 4)] = true := by decide +kernel

/-- 專業機構或技師辦理能源管理法檢查業務認可管理辦法 第 8 條：款的編號是 1、2、1、2 -/
theorem f_01fe9a8603 : proved .itemNumbering [(law_J0130035, .itemLabels 8 0 2)] = true := by decide +kernel

/-- 國土測繪成果資料收費標準 第 4 條：《國土測繪成果資料收費標準》第 4 條第 1 項只有 4 款，沒有第 8 款 -/
theorem f_f98bacf7c6 : proved .noItem [(law_D0060114, .item 4 0 1 8), (law_D0060090, .item 2 0 1 8), (law_D0060114, .item 4 0 1 8), (law_D0060114, .item 4 0 2 8)] = true := by decide +kernel

/-- 興辦工業人使用毗連非都市土地擴展計畫申請審查辦法 第 6 條：《水利法施行細則》第 46 條已刪除 -/
theorem f_0e70c14f56 : proved .deletedArticle [(law_J0110002, .para 46 0 1)] = true := by decide +kernel

/-- 文化創意產業運用國家發展基金提撥投資管理辦法 第 4 條：《文化創意產業運用國家發展基金提撥投資管理辦法》第 3 條沒有分款，沒有第 2 款 -/
theorem f_c7f36cedf4 : proved .noItem [(law_H0170087, .item 3 0 1 2), (law_H0170087, .item 3 0 1 2), (law_H0170087, .item 3 0 1 2)] = true := by decide +kernel

/-- 行政院功能業務與組織調整暫行條例施行期間各機關依組織法規聘任人員權益保障處理辦法 第 4 條：《公務人員退休法》已廢止 -/
theorem f_f18a7f9460 : proved .repealedLaw [(law_S0080001, .art 4 0 false)] = true := by decide +kernel

/-- 行政院功能業務與組織調整暫行條例施行期間各機關依組織法規聘任人員權益保障處理辦法 第 4 條：《學校教職員退休條例》已廢止 -/
theorem f_fb2afee34d : proved .repealedLaw [(law_H0150004, .para 3 0 1)] = true := by decide +kernel

/-- 因天然災害致未產生經濟效益之農牧用地養殖用地及林業用地認定標準 第 3 條：《區域計畫法施行細則》第 15 條第 1 項只有 6 款，沒有第 7 款 -/
theorem f_69b084b85d : proved .noItem [(law_D0070031, .item 15 0 1 7)] = true := by decide +kernel

/-- 家事事件審理細則 第 157 條：《精神衛生法》第 42 條只有 2 項，沒有第 3 項 -/
theorem f_86c960e267 : proved .noParagraph [(law_L0020030, .para 42 0 3)] = true := by decide +kernel

/-- 離岸風力發電示範獎勵辦法 第 15 條：《再生能源發展條例》第 14 條第 2 項沒有分款，沒有第 1 款 -/
theorem f_60f0c51df0 : proved .noItem [(law_J0130032, .item 14 0 2 1), (law_J0130063, .item 14 0 2 1)] = true := by decide +kernel

/-- 消防機具器材及設備登錄機構規費收費標準 第 2 條：《消防機具器材及設備登錄機構規費收費標準》沒有第 7 條 -/
theorem f_1a9f176c38 : proved .noArticle [(law_D0120052, .para 7 0 1)] = true := by decide +kernel

/-- 藥物優良製造準則 第 81 條：前項，但前面沒有 -/
theorem f_63b6231922 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 專科以上學校兼任教師聘任辦法 第 8 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_6de0368221 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 專科以上學校兼任教師聘任辦法 第 8 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_b9a67304a3 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 專科以上學校兼任教師聘任辦法 第 8 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_6e03d3a2e6 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 職業安全衛生顧問服務機構與其顧問服務人員之認可及管理規則 第 9 條：《勞工作業環境監測實施辦法》沒有第 10-2 條 -/
theorem f_90db3e987b : proved .noArticle [(law_N0060033, .art 10 2 false)] = true := by decide +kernel

/-- 緩起訴處分金與認罪協商金補助款收支運用及監督管理辦法 第 4 條：《刑事訴訟法》第 4 條只有 1 項，沒有第 2 項 -/
theorem f_48a2aec1d7 : proved .noParagraph [(law_C0010001, .para 4 0 2), (law_I0030046, .para 4 0 2)] = true := by decide +kernel

/-- 緩起訴處分金與認罪協商金補助款收支運用及監督管理辦法 第 5 條：《刑事訴訟法》第 29 條只有 1 項，沒有第 3 項 -/
theorem f_653c377245 : proved .noParagraph [(law_C0010001, .para 29 0 3), (law_I0030046, .para 29 0 3)] = true := by decide +kernel

/-- 藥品回收處理辦法 第 4 條：《藥事法》第 80 條第 1 項只有 6 款，沒有第 7 款 -/
theorem f_7cf08b1bf9 : proved .noItem [(law_L0030001, .item 80 0 1 7)] = true := by decide +kernel

/-- 專科以上學校遴聘業界專家協同教學實施辦法 第 6 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_ad35c53bcc : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 專科以上學校遴聘業界專家協同教學實施辦法 第 6 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_ba7e77ac96 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 專科以上學校遴聘業界專家協同教學實施辦法 第 6 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_f04006497f : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 現役軍人營區在職專班招生辦法 第 1 條：《推動募兵制暫行條例》已廢止 -/
theorem f_36d47329cc : proved .repealedLaw [(law_F0040030, .art 7 0 false)] = true := by decide +kernel

/-- 高級中等學校遴聘業界專家協同教學實施辦法 第 7 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_d1b41a6c1a : proved .noArticle [(law_H0080067, .item 27 1 1 1)] = true := by decide +kernel

/-- 高級中等學校遴聘業界專家協同教學實施辦法 第 7 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_c1d052f2ea : proved .noArticle [(law_H0080067, .item 27 1 1 2)] = true := by decide +kernel

/-- 高級中等學校遴聘業界專家協同教學實施辦法 第 7 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_41365e2af3_2 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 購買新小型汽機車及中古汽機車報廢或出口換購新車減徵退還新車貨物稅辦法 第 2 條：《購買新小型汽機車及中古汽機車報廢或出口換購新車減徵退還新車貨物稅辦法》第 2 條只有 2 項，沒有第 5 項 -/
theorem f_84880cb09c : proved .noParagraph [(law_G0340140, .para 2 0 5)] = true := by decide +kernel

/-- 有線廣播電視系統經營者營運計畫變更申請許可或報請備查辦法 第 2 條：《有線廣播電視系統經營者營運計畫變更申請許可或報請備查辦法》第 2 條第 1 項只有 7 款，沒有第 10 款 -/
theorem f_dbf0fdbb72 : proved .noItem [(law_P0050051, .item 2 0 1 10), (law_P0050051, .item 2 0 1 10), (law_P0050051, .item 2 0 2 10)] = true := by decide +kernel

/-- 漁船從事魷釣漁撈作業管理辦法 第 39-1 條：《漁船從事魷釣漁撈作業管理辦法》第 39-1 條第 2 項第 2 款沒有分目，沒有第 1 目 -/
theorem f_d6ccb5cb1c : proved .noSubitem [(law_M0050063, .sub 39 1 2 2 1), (law_M0050051, .sub 41 0 2 2 1), (law_M0050051, .sub 31 0 2 2 1)] = true := by decide +kernel

/-- 學校辦理藝術家及專業藝術團體駐校實施辦法 第 11 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_8b251bd7d3 : proved .noArticle [(law_H0080067, .item 27 1 1 1)] = true := by decide +kernel

/-- 學校辦理藝術家及專業藝術團體駐校實施辦法 第 11 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_af913406a9 : proved .noArticle [(law_H0080067, .item 27 1 1 2)] = true := by decide +kernel

/-- 學校辦理藝術家及專業藝術團體駐校實施辦法 第 11 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_dc3a075261_2 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 金融機構防制洗錢辦法 第 1 條：《洗錢防制法》第 9 條只有 2 項，沒有第 3 項 -/
theorem f_257a1c90e6 : proved .noParagraph [(law_G0380131, .para 9 0 3)] = true := by decide +kernel

/-- 資恐防制審議會之運作與制裁例外措施及其限制事項辦法 第 5 條：《資恐防制法》第 6 條第 1 項只有 3 款，沒有第 4 款 -/
theorem f_0e15d35a65 : proved .noItem [(law_I0030047, .item 6 0 1 4)] = true := by decide +kernel

/-- 就業金卡與就業 PASS 卡及創業家簽證規費收費標準 第 4 條：《就業金卡與就業 PASS 卡及創業家簽證規費收費標準》第 4 條第 3 項第 2 款沒有分目，沒有第 2 目 -/
theorem f_5c81cae61f : proved .noSubitem [(law_D0080205, .sub 4 0 3 2 2)] = true := by decide +kernel

/-- 金融科技創新實驗審查會議及評估會議運作辦法 第 6 條：《金融科技創新實驗審查會議及評估會議運作辦法》沒有第 16 條 -/
theorem f_bdcd9b7ad2 : proved .noArticle [(law_G0380258, .para 16 0 2)] = true := by decide +kernel

/-- 特定體育團體建立運動教練資格檢定及管理辦法 第 4 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_2cb5301d8e : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 特定體育團體建立運動教練資格檢定及管理辦法 第 4-1 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_e54e605eea : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 特定體育團體建立運動教練資格檢定及管理辦法 第 13 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_0a4bdece24 : proved .noArticle [(law_H0080067, .para 27 1 1)] = true := by decide +kernel

/-- 偏遠地區學校專案聘任教師甄選聘任辦法 第 14-3 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_08ded0a2b7 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 偏遠地區學校專案聘任教師甄選聘任辦法 第 14-3 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_d1039cad5d : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 偏遠地區學校專案聘任教師甄選聘任辦法 第 14-3 條：《性別平等教育法》沒有第 27-1 條 -/
theorem f_7dd95cbf24 : proved .noArticle [(law_H0080067, .art 27 1 false)] = true := by decide +kernel

/-- 全國性社會福利財團法人會計處理及財務報告編製準則 第 34 條：前5款，但前面沒有 -/
theorem f_c126336de3 : proved .noPrevious [({}, .prev 5 5)] = true := by decide +kernel

/-- 農業部所管特定非公務機關資通安全管理作業辦法 第 1 條：《資通安全管理法》第 16 條只有 3 項，沒有第 6 項 -/
theorem f_6213936697 : proved .noParagraph [(law_A0030297, .para 16 0 6)] = true := by decide +kernel

/-- 環境部所管特定非公務機關資通安全管理作業辦法 第 1 條：《資通安全管理法》第 16 條只有 3 項，沒有第 6 項 -/
theorem f_74b6035378 : proved .noParagraph [(law_A0030297, .para 16 0 6)] = true := by decide +kernel

/-- 海事評議規則 第 2 條：前項，但前面沒有 -/
theorem f_610b4e0261 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 兒童課後照顧服務班與中心不適任人員認定通報資訊蒐集及查詢處理利用辦法 第 10 條：《性別平等教育法》第 2 條第 1 項沒有分款，沒有第 7 款 -/
theorem f_280b27706c : proved .noItem [(law_H0080067, .item 2 0 1 7)] = true := by decide +kernel

/-- 文化部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_7b50c4b96b : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 原住民族委員會對受嚴重特殊傳染性肺炎影響原住民族產業事業振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_c30d16c019 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 交通部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_b1efa84423 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 8 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_e741c3c6f9 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 25-1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_7fc81812d8 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 26 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_dadd840cb4 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 衛生福利部對受嚴重特殊傳染性肺炎影響醫療（事）機構事業產業補償紓困辦法 第 29-1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_2af5122c52 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 特定工廠登記辦法 第 20 條：《特定工廠登記辦法》第 20 條只有 1 項，沒有第 27 項 -/
theorem f_a7d23c615c : proved .noParagraph [(law_J0030152, .para 20 0 27), (law_J0030152, .para 18 0 27)] = true := by decide +kernel

/-- 教育部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_d16227969a : proved .repealedLaw [(law_L0050039, .para 9 0 3)] = true := by decide +kernel

/-- 因應嚴重特殊傳染性肺炎振興三倍券發放辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_d01ddfd57e : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 國家通訊傳播委員會對廣播電視事業協助播送嚴重特殊傳染性肺炎防疫訊息所受影響補貼辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_b54bb957c9 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 因應嚴重特殊傳染性肺炎振興五倍券發放辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem f_cba6091e79 : proved .repealedLaw [(law_L0050039, .art 9 0 false)] = true := by decide +kernel

/-- 外國專業人才及其配偶子女申請永久居留無不良素行認定標準 第 2 條：《外國專業人才延攬及僱用法》第 14 條沒有分款，沒有第 2 款 -/
theorem f_9684390348 : proved .noItem [(law_A0030295, .item 14 0 1 2)] = true := by decide +kernel

/-- 數位發展部協助產業創新活動補助獎勵及輔導辦法 第 5 條：《數位發展部協助產業創新活動補助獎勵及輔導辦法》第 5 條只有 3 款，沒有第 6 款 -/
theorem f_efc8324aea : proved .noItem [(law_J0030155, .item 5 0 1 6), (law_J0040051, .item 3 0 1 6), (law_J0030155, .item 5 0 1 6)] = true := by decide +kernel

/-- 數位發展部協助產業創新活動補助獎勵及輔導辦法 第 5 條：《數位發展部協助產業創新活動補助獎勵及輔導辦法》第 5 條只有 3 款，沒有第 10 款 -/
theorem f_03ef624391 : proved .noItem [(law_J0030155, .item 5 0 1 10), (law_J0040051, .item 3 0 1 10), (law_J0030155, .item 5 0 1 10)] = true := by decide +kernel

/-- 全民共享經濟成果普發現金辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_ac406eaa4d : proved .repealedLaw [(law_A0030343, .art 4 0 false)] = true := by decide +kernel

/-- 文化部執行疫後振興藝文產業及藝文消費措施辦法 第 5 條：《文化部執行疫後振興藝文產業及藝文消費措施辦法》第 5 條第 1 項只有 4 款，沒有第 5 款 -/
theorem f_5ce7ce5493 : proved .noItem [(law_H0170541, .item 5 0 1 5), (law_A0030343, .item 3 0 1 5), (law_H0170541, .item 5 0 1 5), (law_H0170541, .item 5 0 2 5), (law_H0170541, .item 5 0 3 5), (law_H0170541, .item 5 0 4 5)] = true := by decide +kernel

/-- 經濟部推動產業及中小企業升級轉型辦法 第 3 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_22435648d6 : proved .repealedLaw [(law_A0030343, .item 3 0 1 5)] = true := by decide +kernel

/-- 衛生福利部關懷弱勢加發生活補助及擴大實（食）物銀行補助辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_6a8396fcaf : proved .repealedLaw [(law_A0030343, .para 4 0 1)] = true := by decide +kernel

/-- 交通部加速擴大吸引國際觀光客獎勵補助辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_3097d55eac : proved .repealedLaw [(law_A0030343, .para 4 0 1)] = true := by decide +kernel

/-- 農業部執行疫後強化農業韌性及農漁民協助措施辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_9ae3b4c450 : proved .repealedLaw [(law_A0030343, .para 4 0 1)] = true := by decide +kernel

/-- 內政部對中產以下自用住宅貸款戶支持辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem f_447ae31568 : proved .repealedLaw [(law_A0030343, .para 4 0 1)] = true := by decide +kernel

/-- 國民教育及特殊教育輔導團與中心組織運作辦法 第 5 條：前項，但前面沒有 -/
theorem f_3bf2336e79 : proved .noPrevious [({}, .prev 1 1)] = true := by decide +kernel

/-- 再生醫療製劑查驗登記及許可審查準則 第 2 條：《再生醫療製劑查驗登記及許可審查準則》第 2 條沒有分款，沒有第 6 款 -/
theorem f_a862598514 : proved .noItem [(law_L0030147, .item 2 0 1 6), (law_L0030147, .item 2 0 1 6)] = true := by decide +kernel

/-- 外送員交通安全管理規則 第 5 條：《道路交通安全講習委託辦理辦法》第 5 條只有 1 項，沒有第 2 項 -/
theorem f_acbb9cd05f : proved .noParagraph [(law_K0040077, .item 5 0 2 1)] = true := by decide +kernel

/-- 當舖業法 第 3 條：「當舖業」的定義用到「質當」，「質當」的定義又用到「當舖業」 -/
theorem c_5d7bb24d8d : circular (law_D0080075.defs [(3, 0)]) zh!"當舖業" zh!"質當" = true := by decide +kernel

/-- 個人資料保護法 第 2 條：「利用」的定義用到「處理」，「處理」的定義又用到「利用」 -/
theorem c_3f20b11bd5 : circular (law_I0050021.defs [(2, 0)]) zh!"利用" zh!"處理" = true := by decide +kernel

/-- 公路法 第 2 條：「汽車」的定義用到「車輛」，「車輛」的定義又用到「汽車」 -/
theorem c_974866ffdd : circular (law_K0040001.defs [(2, 0)]) zh!"汽車" zh!"車輛" = true := by decide +kernel

/-- 船舶法 第 3 條：「客船」的定義用到「船舶」，「船舶」的定義又用到「客船」 -/
theorem c_121ce7f407 : circular (law_K0070004.defs [(3, 0)]) zh!"客船" zh!"船舶" = true := by decide +kernel

/-- 民用航空法 第 2 條：「航空器」的定義用到「飛航」，「飛航」的定義又用到「航空器」 -/
theorem c_34cec9c9e5 : circular (law_K0090001.defs [(2, 0)]) zh!"航空器" zh!"飛航" = true := by decide +kernel

/-- 勞動基準法 第 2 條：「勞工」的定義用到「雇主」，「雇主」的定義又用到「勞工」 -/
theorem c_df24779c4a : circular (law_N0030001.defs [(2, 0)]) zh!"勞工" zh!"雇主" = true := by decide +kernel

/-- 職業安全衛生法 第 2 條：「勞動場所」的定義用到「工作場所」，「工作場所」的定義又用到「勞動場所」 -/
theorem c_fdf2e36ad8 : circular (law_N0060001.defs [(2, 0)]) zh!"勞動場所" zh!"工作場所" = true := by decide +kernel

/-- 環境用藥管理法 第 5 條：「一般環境用藥」的定義用到「環境用藥原體」，「環境用藥原體」的定義又用到「一般環境用藥」 -/
theorem c_c22984ee6c : circular (law_O0060001.defs [(5, 0)]) zh!"一般環境用藥" zh!"環境用藥原體" = true := by decide +kernel

/-- 金融資產證券化條例 第 4 條：「證券化」的定義用到「資產基礎證券」，「資產基礎證券」的定義又用到「證券化」 -/
theorem c_9ffd418a94 : circular (law_G0380122.defs [(4, 0)]) zh!"證券化" zh!"資產基礎證券" = true := by decide +kernel

/-- 不動產證券化條例 第 4 條：「不動產投資信託」的定義用到「受益證券」，「受益證券」的定義又用到「不動產投資信託」 -/
theorem c_0e858384b9 : circular (law_G0380169.defs [(4, 0)]) zh!"不動產投資信託" zh!"受益證券" = true := by decide +kernel

/-- 核子事故緊急應變法 第 2 條：「緊急應變基本計畫」的定義用到「緊急應變計畫」，「緊急應變計畫」的定義又用到「緊急應變基本計畫」 -/
theorem c_3435d382e9 : circular (law_J0160056.defs [(2, 0)]) zh!"緊急應變基本計畫" zh!"緊急應變計畫" = true := by decide +kernel

/-- 祭祀公業條例 第 3 條：「祭祀公業」的定義用到「設立人」，「設立人」的定義又用到「祭祀公業」 -/
theorem c_4cc742270d : circular (law_D0020063.defs [(3, 0)]) zh!"祭祀公業" zh!"設立人" = true := by decide +kernel

/-- 人體生物資料庫管理條例 第 3 條：「參與者」的定義用到「生物資料庫」，「生物資料庫」的定義又用到「參與者」 -/
theorem c_17e4eed419 : circular (law_L0020164.defs [(3, 0)]) zh!"參與者" zh!"生物資料庫" = true := by decide +kernel

/-- 電子支付機構管理條例 第 3 條：「使用者」的定義用到「電子支付帳戶」，「電子支付帳戶」的定義又用到「使用者」 -/
theorem c_e260c2f24f : circular (law_G0380237.defs [(3, 0)]) zh!"使用者" zh!"電子支付帳戶" = true := by decide +kernel

/-- 中高齡者及高齡者就業促進法 第 3 條：「受僱者」的定義用到「雇主」，「雇主」的定義又用到「受僱者」 -/
theorem c_f2cc35620b : circular (law_N0090055.defs [(3, 0)]) zh!"受僱者" zh!"雇主" = true := by decide +kernel

/-- 外送員權益保障及外送平臺管理法 第 3 條：「外送員」的定義用到「外送平臺業者」，「外送平臺業者」的定義又用到「外送員」 -/
theorem c_634ab84d9b : circular (law_N0020024.defs [(3, 0)]) zh!"外送員" zh!"外送平臺業者" = true := by decide +kernel

/-- 外送員權益保障及外送平臺管理法 第 3 條：「合作商家」的定義用到「外送平臺業者」，「外送平臺業者」的定義又用到「合作商家」 -/
theorem c_fdb55ad993 : circular (law_N0020024.defs [(3, 0)]) zh!"合作商家" zh!"外送平臺業者" = true := by decide +kernel

/-- 在中華民國專屬經濟海域或大陸礁層建造使用改變拆除人工島嶼設施或結構許可辦法 第 3 條：「建造」的定義用到「設施」，「設施」的定義又用到「建造」 -/
theorem c_517dc0c4f1 : circular (law_A0030122.defs [(3, 0)]) zh!"建造" zh!"設施" = true := by decide +kernel

/-- 進出口貨物查驗準則 第 4 條：「人工查驗」的定義用到「驗貨關員」，「驗貨關員」的定義又用到「人工查驗」 -/
theorem c_54c7284653 : circular (law_G0350013.defs [(4, 0)]) zh!"人工查驗" zh!"驗貨關員" = true := by decide +kernel

/-- 貨物通關自動化實施辦法 第 2 條：「通關網路」的定義用到「電子資料傳輸」，「電子資料傳輸」的定義又用到「通關網路」 -/
theorem c_38c1a734cd : circular (law_G0350044.defs [(2, 0)]) zh!"通關網路" zh!"電子資料傳輸" = true := by decide +kernel

/-- 公共藝術設置辦法 第 2 條：「審議會」的定義用到「審議機關」，「審議機關」的定義又用到「審議會」 -/
theorem c_ec2363b31d : circular (law_H0170012.defs [(2, 0)]) zh!"審議會" zh!"審議機關" = true := by decide +kernel

/-- 輸配電設備裝置規則 第 7 條：「路肩」的定義用到「道路」，「道路」的定義又用到「路肩」 -/
theorem c_60fade8ff5 : circular (law_J0030019.defs [(7, 0)]) zh!"路肩" zh!"道路" = true := by decide +kernel

/-- 有線廣播電視系統工程技術管理辦法 第 2 條：「分配線網路」的定義用到「頭端」，「頭端」的定義又用到「分配線網路」 -/
theorem c_4055f6a17f : circular (law_K0060028.defs [(2, 0)]) zh!"分配線網路" zh!"頭端" = true := by decide +kernel

/-- 衛星通信業務管理規則 第 2 條：「經營者」的定義用到「衛星通信業務」，「衛星通信業務」的定義又用到「經營者」 -/
theorem c_c28160b42a : circular (law_K0060046.defs [(2, 0)]) zh!"經營者" zh!"衛星通信業務" = true := by decide +kernel

/-- 化學液體船構造與設備規則 第 2 條：「空艙空間」的定義用到「貨物區域」，「貨物區域」的定義又用到「空艙空間」 -/
theorem c_badfd511c7 : circular (law_K0070036.defs [(2, 0)]) zh!"空艙空間" zh!"貨物區域" = true := by decide +kernel

/-- 液化氣體船構造與設備規則 第 3 條：「次屏壁」的定義用到「貨物圍護系統」，「貨物圍護系統」的定義又用到「次屏壁」 -/
theorem c_e6185be76a : circular (law_K0070038.defs [(3, 0)]) zh!"次屏壁" zh!"貨物圍護系統" = true := by decide +kernel

/-- 航空產品與其各項裝備及零組件適航檢定管理規則 第 2 條：「技術標準件」的定義用到「技術標準規定」，「技術標準規定」的定義又用到「技術標準件」 -/
theorem c_ba873eab4d : circular (law_K0090037.defs [(2, 0)]) zh!"技術標準件" zh!"技術標準規定" = true := by decide +kernel

/-- 漁船船員管理規則 第 2 條：「幹部船員」的定義用到「管輪」，「管輪」的定義又用到「幹部船員」 -/
theorem c_77e9730ba1 : circular (law_M0050006.defs [(2, 0)]) zh!"幹部船員" zh!"管輪" = true := by decide +kernel

/-- 鼓勵公民營機構興建營運垃圾焚化廠作業辦法 第 2 條：「申請人」的定義用到「興建營運公司」，「興建營運公司」的定義又用到「申請人」 -/
theorem c_5edb0305c8 : circular (law_O0050022.defs [(2, 0)]) zh!"申請人" zh!"興建營運公司" = true := by decide +kernel

/-- 公務人員考試及格人員分發辦法 第 2 條：「分發」的定義用到「考試」，「考試」的定義又用到「分發」 -/
theorem c_7ad517835a : circular (law_S0100002.defs [(2, 0)]) zh!"分發" zh!"考試" = true := by decide +kernel

/-- 廢乾電池回收貯存清除處理方法及設施標準 第 2 條：「再利用」的定義用到「處理」，「處理」的定義又用到「再利用」 -/
theorem c_5150eccbc1 : circular (law_O0050059.defs [(2, 0)]) zh!"再利用" zh!"處理" = true := by decide +kernel

/-- 公路通行費徵收管理辦法 第 2 條：「收費區」的定義用到「電子收費」，「電子收費」的定義又用到「收費區」 -/
theorem c_f50e2399e9 : circular (law_K0040047.defs [(2, 0)]) zh!"收費區" zh!"電子收費" = true := by decide +kernel

/-- 蒙特婁議定書列管化學物質管理辦法 第 2 條：「列管化學物質」的定義用到「原生」，「原生」的定義又用到「列管化學物質」 -/
theorem c_02d96f806e : circular (law_O0020074.defs [(2, 0)]) zh!"列管化學物質" zh!"原生" = true := by decide +kernel

/-- 專利電子申請及電子送達實施辦法 第 2 條：「受送達人」的定義用到「電子送達」，「電子送達」的定義又用到「受送達人」 -/
theorem c_ca5282e12f : circular (law_J0070037.defs [(2, 0)]) zh!"受送達人" zh!"電子送達" = true := by decide +kernel

/-- 適用所得稅協定查核準則 第 3 條：「他方締約國」的定義用到「所得稅協定」，「所得稅協定」的定義又用到「他方締約國」 -/
theorem c_8abb20eb9c : circular (law_G0340125.defs [(3, 0)]) zh!"他方締約國" zh!"所得稅協定" = true := by decide +kernel

/-- 工業專用港或工業專用碼頭規劃興建經營管理辦法 第 3 條：「公民營事業」的定義用到「工業專用碼頭」，「工業專用碼頭」的定義又用到「公民營事業」 -/
theorem c_487dcc9662 : circular (law_J0030104.defs [(3, 0)]) zh!"公民營事業" zh!"工業專用碼頭" = true := by decide +kernel

/-- 溫室氣體認證機構及查驗機構管理辦法 第 2 條：「查驗」的定義用到「確證」，「確證」的定義又用到「查驗」 -/
theorem c_92d607b16c : circular (law_O0020104.defs [(2, 0)]) zh!"查驗" zh!"確證" = true := by decide +kernel

/-- 臺灣與澳門避免航空企業雙重課稅協議互免營業稅及所得稅辦法 第 2 條：「航空企業」的定義用到「航空運輸」，「航空運輸」的定義又用到「航空企業」 -/
theorem c_2c855200a2 : circular (law_G0340152.defs [(2, 0)]) zh!"航空企業" zh!"航空運輸" = true := by decide +kernel

/-- 化粧品優良製造準則 第 2 條：「成品」的定義用到「裝運」，「裝運」的定義又用到「成品」 -/
theorem c_709108a160 : circular (law_L0030105.defs [(2, 0)]) zh!"成品" zh!"裝運" = true := by decide +kernel

/-- 電信號碼申請及核配辦法 第 2 條：「用戶號碼」的定義用到「電信號碼」，「電信號碼」的定義又用到「用戶號碼」 -/
theorem c_1472ac1bcb : circular (law_K0060119.defs [(2, 0)]) zh!"用戶號碼" zh!"電信號碼" = true := by decide +kernel

/-- 業餘無線電人員及電臺管理辦法 第 2 條：「外接射頻功率放大器」的定義用到「發射機」，「發射機」的定義又用到「外接射頻功率放大器」 -/
theorem c_e4d776974f : circular (law_K0060145.defs [(2, 0)]) zh!"外接射頻功率放大器" zh!"發射機" = true := by decide +kernel

/-- 國民法官個人資料保護辦法 第 2 條：「利用」的定義用到「處理」，「處理」的定義又用到「利用」 -/
theorem c_566469bcfb : circular (law_C0010044.defs [(2, 0)]) zh!"利用" zh!"處理" = true := by decide +kernel

/-- 個人適用企業併購法延緩課徵所得稅辦法 第 2 條：「決議合併、分割日」的定義用到「消滅公司、被分割公司」，「消滅公司、被分割公司」的定義又用到「決議合併、分割日」 -/
theorem c_fc4ec4cdc9 : circular (law_G0340169.defs [(2, 0)]) zh!"決議合併、分割日" zh!"消滅公司、被分割公司" = true := by decide +kernel

/-- 溫室氣體減量額度交易拍賣及移轉管理辦法 第 2 條：「交易平台」的定義用到「拍賣」，「拍賣」的定義又用到「交易平台」 -/
theorem c_9ecc04f845 : circular (law_O0020138.defs [(2, 0)]) zh!"交易平台" zh!"拍賣" = true := by decide +kernel

/-- 自願性產品碳足跡核定標示及管理辦法 第 2 條：「標示」的定義用到「產品碳足跡標籤」，「產品碳足跡標籤」的定義又用到「標示」 -/
theorem c_1264aa896f : circular (law_O0020142.defs [(2, 0)]) zh!"標示" zh!"產品碳足跡標籤" = true := by decide +kernel

/-- 工程安全設計及整體工程統合管理辦法 第 2 條：「主施工者」的定義用到「統合管理」，「統合管理」的定義又用到「主施工者」 -/
theorem c_0b4c72c8d8 : circular (law_N0060088.defs [(2, 0)]) zh!"主施工者" zh!"統合管理" = true := by decide +kernel

/-- 戒嚴時期不當叛亂暨匪諜審判案件補償條例 第 15-1 條：《戡亂時期檢肅匪諜條例》已廢止 -/
theorem m_7f7692bae0 : namesRepealed law_C0000012 zh!"戡亂時期檢肅匪諜條例" (law_F0120018.nodes (15, 1)) = true := by decide +kernel

/-- 國史館組織條例 第 6 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_3283cc76b3 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_A0010017.nodes (6, 0)) = true := by decide +kernel

/-- 司法院組織法 第 12 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_404b3bde53 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_A0010051.nodes (12, 0)) = true := by decide +kernel

/-- 離島建設條例 第 9 條：《金門馬祖東沙南沙地區安全及輔導條例》已廢止 -/
theorem m_5706202da6 : namesRepealed law_F0070011 zh!"金門馬祖東沙南沙地區安全及輔導條例" (law_A0030121.nodes (9, 0)) = true := by decide +kernel

/-- 中華民國六十四年罪犯減刑條例 第 4 條：《懲治叛亂條例》已廢止 -/
theorem m_b2b89d85af : namesRepealed law_C0000010 zh!"懲治叛亂條例" (law_C0010007.nodes (4, 0)) = true := by decide +kernel

/-- 中華民國七十七年罪犯減刑條例 第 4 條：《懲治叛亂條例》已廢止 -/
theorem m_46e21d83f1 : namesRepealed law_C0000010 zh!"懲治叛亂條例" (law_C0010017.nodes (4, 0)) = true := by decide +kernel

/-- 中華民國八十年罪犯減刑條例 第 3 條：《國家總動員法》已廢止 -/
theorem m_682951a414 : namesRepealed law_A0030024 zh!"國家總動員法" (law_C0010018.nodes (3, 0)) = true := by decide +kernel

/-- 農民健康保險條例 第 4 條：《農民健康保險爭議事項審議辦法》已廢止 -/
theorem m_815916aabf : namesRepealed law_D0050087 zh!"農民健康保險爭議事項審議辦法" (law_D0050084.nodes (4, 0)) = true := by decide +kernel

/-- 國軍老舊眷村改建條例 第 23 條：《國民住宅條例》已廢止 -/
theorem m_cb14a77db2 : namesRepealed law_D0070081 zh!"國民住宅條例" (law_F0140013.nodes (23, 0)) = true := by decide +kernel

/-- 國有財產法 第 52 條：《國民住宅條例》已廢止 -/
theorem m_53c438dd5c : namesRepealed law_D0070081 zh!"國民住宅條例" (law_G0370001.nodes (52, 0)) = true := by decide +kernel

/-- 國立故宮博物院組織法 第 6 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_bef17c5201 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_H0190006.nodes (6, 0)) = true := by decide +kernel

/-- 公營事業移轉民營條例 第 9 條：《公務人員退休法》已廢止 -/
theorem m_9bf733c1e7 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_J0120044.nodes (9, 0)) = true := by decide +kernel

/-- 交通部民用航空局民航人員訓練所組織條例 第 5 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_0881c8f3b9 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_K0000057.nodes (5, 0)) = true := by decide +kernel

/-- 交通部基隆港務局船舶機械修造工廠組織條例 第 1 條：《交通部基隆港務局組織條例》已廢止 -/
theorem m_6d4497b2eb : namesRepealed law_K0000063 zh!"交通部基隆港務局組織條例" (law_K0000066.nodes (1, 0)) = true := by decide +kernel

/-- 交通部臺中港務局棧埠管理處組織條例 第 1 條：《交通部臺中港務局組織條例》已廢止 -/
theorem m_26572eb989 : namesRepealed law_K0000070 zh!"交通部臺中港務局組織條例" (law_K0000071.nodes (1, 0)) = true := by decide +kernel

/-- 交通部高雄港務局船舶機械修造工廠組織條例 第 1 條：《交通部高雄港務局組織條例》已廢止 -/
theorem m_9f838f6668 : namesRepealed law_K0000074 zh!"交通部高雄港務局組織條例" (law_K0000076.nodes (1, 0)) = true := by decide +kernel

/-- 交通部花蓮港務局港埠工程處組織條例 第 1 條：《交通部花蓮港務局組織條例》已廢止 -/
theorem m_5d0a592eab : namesRepealed law_K0000079 zh!"交通部花蓮港務局組織條例" (law_K0000081.nodes (1, 0)) = true := by decide +kernel

/-- 緊急醫療救護法 第 41 條：《救護車裝備標準》已廢止 -/
theorem m_b901413824 : namesRepealed law_L0020048 zh!"救護車裝備標準" (law_L0020045.nodes (41, 0)) = true := by decide +kernel

/-- 畜牧法 第 22 條：《乳業管理規則》已廢止 -/
theorem m_edc6968162 : namesRepealed law_M0060003 zh!"乳業管理規則" (law_M0060023.nodes (22, 0)) = true := by decide +kernel

/-- 公務人員任用法 第 37 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_8b863f0c76 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_S0020001.nodes (37, 0)) = true := by decide +kernel

/-- 交通部民用航空局所屬航空站組織通則 第 11 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_fc5bd3a66f : namesRepealed law_S0020003 zh!"雇員管理規則" (law_K0000083.nodes (11, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例 第 11 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_b86d9cfa1b : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080016.nodes (11, 0)) = true := by decide +kernel

/-- 宣告動員戡亂時期終止 第 1 條：《動員戡亂時期臨時條款》已廢止 -/
theorem m_0f4718b9ca : namesRepealed law_A0000005 zh!"動員戡亂時期臨時條款" (law_A0000017.nodes (1, 0)) = true := by decide +kernel

/-- 幼兒教育及照顧法 第 21 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_dd514fd0b4 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_H0070031.nodes (21, 0)) = true := by decide +kernel

/-- 公平交易委員會組織法 第 15 條：《派用人員派用條例》已廢止 -/
theorem m_a13058f748 : namesRepealed law_S0020016 zh!"派用人員派用條例" (law_J0150011.nodes (15, 0)) = true := by decide +kernel

/-- 教保服務人員條例 第 28 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_d160b9faa7 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_H0070071.nodes (28, 0)) = true := by decide +kernel

/-- 電信管理法 第 1 條：《民營公用事業監督條例》已廢止 -/
theorem m_cebacb2ac5 : namesRepealed law_J0030008 zh!"民營公用事業監督條例" (law_K0060111.nodes (1, 0)) = true := by decide +kernel

/-- 行政院公共工程委員會辦事細則 第 25 條：《事務管理規則》已廢止 -/
theorem m_d00f655503 : namesRepealed law_A0030027 zh!"事務管理規則" (law_A0020047.nodes (25, 0)) = true := by decide +kernel

/-- 少年安置輔導之福利及教養機構設置管理辦法 第 5 條：《少年及兒童保護事件執行辦法》已廢止 -/
theorem m_d301a8b63f : namesRepealed law_I0030012 zh!"少年及兒童保護事件執行辦法" (law_D0050036.nodes (5, 0)) = true := by decide +kernel

/-- 平均地權條例施行細則 第 33 條：《獎勵投資條例》已廢止 -/
theorem m_1c84b9587e : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_D0060010.nodes (33, 0)) = true := by decide +kernel

/-- 非都市土地使用管制規則 第 22-2 條：《獎勵投資條例》已廢止 -/
theorem m_3da1eef2a7 : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_D0060013.nodes (22, 2)) = true := by decide +kernel

/-- 都市計畫法臺灣省施行細則（89.12.29 訂定） 第 22 條：《獎勵投資條例》已廢止 -/
theorem m_f15e5bb47b : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_D0070012.nodes (22, 0)) = true := by decide +kernel

/-- 建築師法施行細則 第 5 條：《建築師檢覈辦法》已廢止 -/
theorem m_a6b60138e5 : namesRepealed law_R0040020 zh!"建築師檢覈辦法" (law_D0070125.nodes (5, 0)) = true := by decide +kernel

/-- 駐衛警察人員退職補償金發給辦法 第 6 條：《學校教職員撫卹條例》已廢止 -/
theorem m_9a55c9463e : namesRepealed law_H0150006 zh!"學校教職員撫卹條例" (law_D0080104.nodes (6, 0)) = true := by decide +kernel

/-- 退伍除役軍官士官退除給與其他現金給與補償金發給辦法 第 2 條：《陸海空軍軍官服役條例》已廢止 -/
theorem m_b9bd2ce329 : namesRepealed law_F0040003 zh!"陸海空軍軍官服役條例" (law_F0030034.nodes (2, 0)) = true := by decide +kernel

/-- 退伍除役軍官士官退除給與其他現金給與補償金發給辦法 第 14 條：《學校教職員退休條例》已廢止 -/
theorem m_e92b92a3d3 : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_F0030034.nodes (14, 0)) = true := by decide +kernel

/-- 原臺灣省菸酒公賣局現職人員離退辦法 第 4 條：《公務人員退休法》已廢止 -/
theorem m_4b2e746489 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_G0330028.nodes (4, 0)) = true := by decide +kernel

/-- 營利事業委託會計師查核簽證申報所得稅辦法 第 6 條：《促進產業升級條例》已廢止 -/
theorem m_5ddf494876 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_G0340009.nodes (6, 0)) = true := by decide +kernel

/-- 金融機構間資金移轉帳務清算之金融資訊服務事業許可及管理辦法 第 5 條：《電子票證發行管理條例》已廢止 -/
theorem m_a0d03b993e_2 : namesRepealed law_G0380207 zh!"電子票證發行管理條例" (law_G0380085.nodes (5, 0)) = true := by decide +kernel

/-- 臺灣省有財產所有權移轉國有及管理機關變更登記作業辦法 第 1 條：《臺灣省政府功能業務與組織調整暫行條例》已廢止 -/
theorem m_d42621a8ae : namesRepealed law_A0040012 zh!"臺灣省政府功能業務與組織調整暫行條例" (law_G0370020.nodes (1, 0)) = true := by decide +kernel

/-- 金融保險業募集設立公開說明書應行記載事項準則 第 25 條：《保險業管理辦法》已廢止 -/
theorem m_f19ba6172a : namesRepealed law_G0390004 zh!"保險業管理辦法" (law_G0400028.nodes (25, 0)) = true := by decide +kernel

/-- 教育人員任用條例施行細則 第 4 條：《社會教育法》已廢止 -/
theorem m_ca850f8ade : namesRepealed law_H0080001 zh!"社會教育法" (law_H0150018.nodes (4, 0)) = true := by decide +kernel

/-- 九二一地震災區歷史建築修復工程採購辦法 第 12 條：《營造業管理規則》已廢止 -/
theorem m_59d86ad32d : namesRepealed law_D0070120 zh!"營造業管理規則" (law_H0170027.nodes (12, 0)) = true := by decide +kernel

/-- 仲裁機構組織與調解程序及費用規則 第 52 條：《民事訴訟費用法》已廢止 -/
theorem m_131dd1f18f : namesRepealed law_B0010003 zh!"民事訴訟費用法" (law_I0020016.nodes (52, 0)) = true := by decide +kernel

/-- 保安處分累進處遇規程 第 17 條：《竊盜犯贓物犯保安處分條例》已廢止 -/
theorem m_c5e10d206d : namesRepealed law_I0030004 zh!"竊盜犯贓物犯保安處分條例" (law_I0040026.nodes (17, 0)) = true := by decide +kernel

/-- 少年矯正學校特別獎勵及加給支給辦法 第 3 條：《高級中等以下學校及幼稚園教師在職進修辦法》已廢止 -/
theorem m_a3090eb34f : namesRepealed law_H0050010 zh!"高級中等以下學校及幼稚園教師在職進修辦法" (law_I0040045.nodes (3, 0)) = true := by decide +kernel

/-- 公營事業移轉民營條例施行細則 第 19 條：《公務人員退休法》已廢止 -/
theorem m_de5c062df5 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_J0120045.nodes (19, 0)) = true := by decide +kernel

/-- 公營事業移轉民營條例施行細則 第 19 條：《公務人員撫卹法》已廢止 -/
theorem m_8870330703 : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_J0120045.nodes (19, 0)) = true := by decide +kernel

/-- 工廠管理輔導法施行細則 第 16 條：《獎勵投資條例》已廢止 -/
theorem m_61f06674f2 : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_J0030068.nodes (16, 0)) = true := by decide +kernel

/-- 加油站設置管理規則（91.01.16訂定） 第 7 條：《獎勵投資條例》已廢止 -/
theorem m_158b515118 : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_J0120032.nodes (7, 0)) = true := by decide +kernel

/-- 郵政總局軍郵總管理處組織規程 第 1 條：《交通部郵政總局組織法》已廢止 -/
theorem m_33c2dcc59d : namesRepealed law_K0000006 zh!"交通部郵政總局組織法" (law_K0000029.nodes (1, 0)) = true := by decide +kernel

/-- 道路交通安全講習辦法 第 11 條：《兒童福利法》已廢止 -/
theorem m_6b822a56d5 : namesRepealed law_D0050002 zh!"兒童福利法" (law_K0040017.nodes (11, 0)) = true := by decide +kernel

/-- 廣播電視業者設置地球電臺管理辦法 第 25 條：《電波監理業務管理辦法》已廢止 -/
theorem m_fbab72443a : namesRepealed law_K0060013 zh!"電波監理業務管理辦法" (law_K0060031.nodes (25, 0)) = true := by decide +kernel

/-- 第二類電信事業管理規則 第 16-1 條：《號碼可攜服務管理辦法》已廢止 -/
theorem m_1ce0b0f629 : namesRepealed law_K0060070 zh!"號碼可攜服務管理辦法" (law_K0060038.nodes (16, 1)) = true := by decide +kernel

/-- 第二類電信事業管理規則 第 28 條：《電信號碼管理辦法》已廢止 -/
theorem m_a1242d599d : namesRepealed law_K0060066 zh!"電信號碼管理辦法" (law_K0060038.nodes (28, 0)) = true := by decide +kernel

/-- 第二類電信事業管理規則 第 30 條：《電信普及服務管理辦法》已廢止 -/
theorem m_4d6761b7d1 : namesRepealed law_K0060059 zh!"電信普及服務管理辦法" (law_K0060038.nodes (30, 0)) = true := by decide +kernel

/-- 固定通信業務管理規則 第 56 條：《電信號碼管理辦法》已廢止 -/
theorem m_dd7907f969 : namesRepealed law_K0060066 zh!"電信號碼管理辦法" (law_K0060050.nodes (56, 0)) = true := by decide +kernel

/-- 船舶設備規則 第 212 條：《海水污染管理規則》已廢止 -/
theorem m_1f814d3aad : namesRepealed law_K0080007 zh!"海水污染管理規則" (law_K0070016.nodes (212, 0)) = true := by decide +kernel

/-- 國營航空站噪音補償金分配及使用辦法 第 3 條：《職業學校法》已廢止 -/
theorem m_ee6b20178a : namesRepealed law_H0040006 zh!"職業學校法" (law_K0090038.nodes (3, 0)) = true := by decide +kernel

/-- 藥劑生資格及管理辦法 第 7 條：《藥師執業登記及繼續教育辦法》已廢止 -/
theorem m_a6fbfad833 : namesRepealed law_L0030068 zh!"藥師執業登記及繼續教育辦法" (law_L0030020.nodes (7, 0)) = true := by decide +kernel

/-- 勞動檢查員遴用及專業訓練辦法 第 2 條：《派用人員派用條例》已廢止 -/
theorem m_9251f35531 : namesRepealed law_S0020016 zh!"派用人員派用條例" (law_N0070006.nodes (2, 0)) = true := by decide +kernel

/-- 臺灣地區與大陸地區人民關係條例施行細則 第 31 條：《公務人員撫卹法》已廢止 -/
theorem m_f0624c781f : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_Q0010002.nodes (31, 0)) = true := by decide +kernel

/-- 對香港澳門投資或技術合作審核處理辦法 第 10 條：《促進產業升級條例》已廢止 -/
theorem m_cecf09cf40 : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_Q0040014.nodes (10, 0)) = true := by decide +kernel

/-- 現職公務人員改任辦法 第 10 條：《派用人員派用條例》已廢止 -/
theorem m_a9abab0b33 : namesRepealed law_S0020016 zh!"派用人員派用條例" (law_S0020022.nodes (10, 0)) = true := by decide +kernel

/-- 中華電信股份有限公司從業人員退休撫卹及資遣辦法 第 1 條：《中華電信股份有限公司條例》已廢止 -/
theorem m_f1c304ddd3 : namesRepealed law_K0000053 zh!"中華電信股份有限公司條例" (law_S0080015.nodes (1, 0)) = true := by decide +kernel

/-- 公務人員遺族照護辦法 第 2 條：《公務人員撫卹法》已廢止 -/
theorem m_fb5d206a3d : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_S0090003.nodes (2, 0)) = true := by decide +kernel

/-- 更生保護會接受政府補助及向外籌募經費管理辦法 第 4 條：《審計機關審核團體私人領受公款補助辦法》已廢止 -/
theorem m_f8cc9dd018 : namesRepealed law_U0010011 zh!"審計機關審核團體私人領受公款補助辦法" (law_I0050018.nodes (4, 0)) = true := by decide +kernel

/-- 產業園區污水下水道系統廢污水處理及排放改善輔導辦法 第 3 條：《促進產業升級條例》已廢止 -/
theorem m_511173a3fc : namesRepealed law_J0040016 zh!"促進產業升級條例" (law_J0030072.nodes (3, 0)) = true := by decide +kernel

/-- 中央銀行及中央存款保險股份有限公司現職金融檢查人員轉任行政院金融監督管理委員會及所屬機關比照改任官職等級及退撫事項辦法 第 4 條：《公務人員退休法》已廢止 -/
theorem m_787ceafc71 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080018.nodes (4, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 6 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_fb31c95c8c : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080020.nodes (6, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 9 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_c58170097f : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080020.nodes (9, 0)) = true := by decide +kernel

/-- 政務人員退職撫卹條例施行細則 第 42 條：《政務人員退職酬勞金給與條例》已廢止 -/
theorem m_46ec64280a : namesRepealed law_S0080004 zh!"政務人員退職酬勞金給與條例" (law_S0080020.nodes (42, 0)) = true := by decide +kernel

/-- 經濟部能源委員會現職人員轉任經濟部能源局比照改任官職等級及退撫事項辦法 第 4 條：《公務人員撫卹法》已廢止 -/
theorem m_5a13d353f3 : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_S0080023.nodes (4, 0)) = true := by decide +kernel

/-- 交通部花蓮港務局辦事細則 第 6 條：《商港棧埠管理規則》已廢止 -/
theorem m_8c38153cf7 : namesRepealed law_K0080008 zh!"商港棧埠管理規則" (law_K0010063.nodes (6, 0)) = true := by decide +kernel

/-- 交通部臺灣鐵路管理局嘉義工務段辦事細則 第 7 條：《事務管理規則》已廢止 -/
theorem m_d241325d52 : namesRepealed law_A0030027 zh!"事務管理規則" (law_K0010094.nodes (7, 0)) = true := by decide +kernel

/-- 交通部臺灣鐵路管理局工務養護總隊辦事細則 第 7 條：《事務管理規則》已廢止 -/
theorem m_5e6a8683c8 : namesRepealed law_A0030027 zh!"事務管理規則" (law_K0010098.nodes (7, 0)) = true := by decide +kernel

/-- 無線寬頻接取業務管理規則 第 78 條：《號碼可攜服務管理辦法》已廢止 -/
theorem m_44a67ebc42 : namesRepealed law_K0060070 zh!"號碼可攜服務管理辦法" (law_K0060080.nodes (78, 0)) = true := by decide +kernel

/-- 國民年金法施行細則 第 43-1 條：《退休公務人員一次退休金優惠存款辦法》已廢止 -/
theorem m_af774f56c9 : namesRepealed law_G0380023 zh!"退休公務人員一次退休金優惠存款辦法" (law_D0050167.nodes (43, 1)) = true := by decide +kernel

/-- 境外結構型商品管理規則 第 12 條：《銀行內部控制及稽核制度實施辦法》已廢止 -/
theorem m_9d86c0f9b3 : namesRepealed law_G0380123 zh!"銀行內部控制及稽核制度實施辦法" (law_G0380212.nodes (12, 0)) = true := by decide +kernel

/-- 中央健康保險局現職人員轉任行政院衛生署中央健康保險局比照改任官職等級及退撫事項辦法 第 4 條：《公務人員退休法》已廢止 -/
theorem m_4ad1ca0850 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080027.nodes (4, 0)) = true := by decide +kernel

/-- 行政院及所屬各級機關精簡人員優惠退離辦法 第 4 條：《臺灣省政府功能業務與組織調整暫行條例》已廢止 -/
theorem m_d0b82777c9 : namesRepealed law_A0040012 zh!"臺灣省政府功能業務與組織調整暫行條例" (law_S0110039.nodes (4, 0)) = true := by decide +kernel

/-- 交通部民用航空局及所屬改制機場公司之航空站隨同轉調繼續任用人員人事管理辦法 第 7 條：《公務人員退休法》已廢止 -/
theorem m_341eb5a2c2 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_K0090073.nodes (7, 0)) = true := by decide +kernel

/-- 行政院功能業務與組織調整暫行條例施行期間各機關依組織法規聘任人員權益保障處理辦法 第 4 條：《學校教職員退休條例》已廢止 -/
theorem m_3200d717e9 : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_S0110041.nodes (4, 0)) = true := by decide +kernel

/-- 加氣站設置管理規則（91.01.16訂定） 第 6 條：《獎勵投資條例》已廢止 -/
theorem m_ef5b6ec509 : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_J0120052.nodes (6, 0)) = true := by decide +kernel

/-- 政府各機關協助國家情報工作應配合事項辦法 第 15 條：《公務人員退休法》已廢止 -/
theorem m_b8f687ff7a : namesRepealed law_S0080001 zh!"公務人員退休法" (law_A0020154.nodes (15, 0)) = true := by decide +kernel

/-- 交通部各港務局及所屬機構隨同轉調臺灣港務股份有限公司繼續任用人員人事管理辦法 第 7 條：《公務人員撫卹法》已廢止 -/
theorem m_155ee2cb6f : namesRepealed law_S0090001 zh!"公務人員撫卹法" (law_K0080033.nodes (7, 0)) = true := by decide +kernel

/-- 藥物優良製造準則 第 62 條：《醫療器材管理辦法》已廢止 -/
theorem m_0180480424 : namesRepealed law_L0030054 zh!"醫療器材管理辦法" (law_L0030073.nodes (62, 0)) = true := by decide +kernel

/-- 行動寬頻業務管理規則 第 64 條：《平等接取服務管理辦法》已廢止 -/
theorem m_e63d04e0d4 : namesRepealed law_K0060065 zh!"平等接取服務管理辦法" (law_K0060091.nodes (64, 0)) = true := by decide +kernel

/-- 行動寬頻業務管理規則 第 85 條：《無線電頻率使用費收費標準》已廢止 -/
theorem m_5e3a8c30a2 : namesRepealed law_K0060081 zh!"無線電頻率使用費收費標準" (law_K0060091.nodes (85, 0)) = true := by decide +kernel

/-- 勞工保險監理委員會現職人員轉任勞動部暨勞工保險局現職人員轉任勞動部勞工保險局、勞動部職業安全衛生署與勞動部勞動基金運用局比照改任官職等級及退撫事項辦法 第 4 條：《公務人員退休法》已廢止 -/
theorem m_e4e4ded733 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080031.nodes (4, 0)) = true := by decide +kernel

/-- 與境外機構合作或協助境外機構於我國境內從事電子支付機構業務相關行為管理辦法 第 8 條：《電子票證發行管理條例》已廢止 -/
theorem m_47ab9f42ad : namesRepealed law_G0380207 zh!"電子票證發行管理條例" (law_G0380239.nodes (8, 0)) = true := by decide +kernel

/-- 境外僱用非我國籍船員許可及管理辦法 第 34 條：《跨國境人口販運防制及被害人保護辦法》已廢止 -/
theorem m_639a307c6f : namesRepealed law_D0080175 zh!"跨國境人口販運防制及被害人保護辦法" (law_M0050061.nodes (34, 0)) = true := by decide +kernel

/-- 公務人員退休資遣撫卹法施行細則 第 9 條：《公務人員退休法》已廢止 -/
theorem m_d193418429 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080035.nodes (9, 0)) = true := by decide +kernel

/-- 公務人員退休資遣撫卹法施行細則 第 50 條：《公務人員退休法》已廢止 -/
theorem m_8a1e3ef200 : namesRepealed law_S0080001 zh!"公務人員退休法" (law_S0080035.nodes (50, 0)) = true := by decide +kernel

/-- 產業園區閒置土地認定與輔導使用及強制拍賣辦法 第 2 條：《獎勵投資條例》已廢止 -/
theorem m_f93cfe21b1 : namesRepealed law_J0040010 zh!"獎勵投資條例" (law_J0030137.nodes (2, 0)) = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 12 條：《雇員管理規則（76.01.14訂定）》已廢止 -/
theorem m_56113b99c2 : namesRepealed law_S0020003 zh!"雇員管理規則" (law_H0150051.nodes (12, 0)) = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 29 條：《學校教職員退休條例》已廢止 -/
theorem m_a60a617c13 : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_H0150051.nodes (29, 0)) = true := by decide +kernel

/-- 公立學校教職員退休資遣撫卹條例施行細則 第 54 條：《學校教職員退休條例》已廢止 -/
theorem m_ad38821411 : namesRepealed law_H0150004 zh!"學校教職員退休條例" (law_H0150051.nodes (54, 0)) = true := by decide +kernel

/-- 經濟部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem m_1e679d27c9 : namesRepealed law_L0050039 zh!"嚴重特殊傳染性肺炎防治及紓困振興特別條例" (law_J0140018.nodes (1, 0)) = true := by decide +kernel

/-- 客家委員會對受嚴重特殊傳染性肺炎影響發生營運困難產業振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem m_90ee34b8ca : namesRepealed law_L0050039 zh!"嚴重特殊傳染性肺炎防治及紓困振興特別條例" (law_D0140025.nodes (1, 0)) = true := by decide +kernel

/-- 教育部對受嚴重特殊傳染性肺炎影響發生營運困難產業事業紓困振興辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem m_c6b87721e4 : namesRepealed law_L0050039 zh!"嚴重特殊傳染性肺炎防治及紓困振興特別條例" (law_H0010068.nodes (1, 0)) = true := by decide +kernel

/-- 因應嚴重特殊傳染性肺炎振興五倍券發放辦法 第 1 條：《嚴重特殊傳染性肺炎防治及紓困振興特別條例》已廢止 -/
theorem m_b675690db5 : namesRepealed law_L0050039 zh!"嚴重特殊傳染性肺炎防治及紓困振興特別條例" (law_J0140020.nodes (1, 0)) = true := by decide +kernel

/-- 文化部執行疫後振興藝文產業及藝文消費措施辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem m_f08ea2e44f : namesRepealed law_A0030343 zh!"疫後強化經濟與社會韌性及全民共享經濟成果特別條例" (law_H0170541.nodes (1, 0)) = true := by decide +kernel

/-- 教育部疫後就學貸款補助辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem m_46439f45ad : namesRepealed law_A0030343 zh!"疫後強化經濟與社會韌性及全民共享經濟成果特別條例" (law_H0010069.nodes (1, 0)) = true := by decide +kernel

/-- 內政部對中產以下自用住宅貸款戶支持辦法 第 1 條：《疫後強化經濟與社會韌性及全民共享經濟成果特別條例》已廢止 -/
theorem m_e65b468904 : namesRepealed law_A0030343 zh!"疫後強化經濟與社會韌性及全民共享經濟成果特別條例" (law_D0070301.nodes (1, 0)) = true := by decide +kernel

/-- 建築技術規則建築設備編 第 51 條：「第一一四第二款」少了「條」字 -/
theorem w_80af73f6e2 : hasMissingWord (law_D0070117.lines (51, 0)) zh!"第一一四第二款" zh!"第一一四條第二款" = true := by decide +kernel

/-- 固定污染源自行或委託檢測及申報管理辦法 第 33 條：「第二十二第二項」少了「條」字 -/
theorem w_9b2ce4d6f8 : hasMissingWord (law_O0020054.lines (33, 0)) zh!"第二十二第二項" zh!"第二十二條第二項" = true := by decide +kernel

/-- 漁船兼營珊瑚漁業管理辦法 第 19 條：「第十二第三項」少了「條」字 -/
theorem w_499b5a4a3c : hasMissingWord (law_M0050038.lines (19, 0)) zh!"第十二第三項" zh!"第十二條第三項" = true := by decide +kernel

/-- 國民法官選任辦法 第 26 條：「第十六第一項」少了「條」字 -/
theorem w_e0372536b8 : hasMissingWord (law_C0010043.lines (26, 0)) zh!"第十六第一項" zh!"第十六條第一項" = true := by decide +kernel
end TaiwanLaw.Statutes
