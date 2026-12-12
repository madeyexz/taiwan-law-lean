const $ = selector => document.querySelector(selector)
const en = localStorage.taxLang === 'en'
const t = (zh, eng) => en ? eng : zh
const pick = values => values[Number(en)]
const fmt = n => n.toLocaleString('en-US')
const esc = s => String(s).replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;')
if (en) {
  document.documentElement.lang = 'en'
  document.querySelectorAll('[data-en]').forEach(el => el.textContent = el.dataset.en)
  $('#lang').textContent = '中文'
  $('#search').placeholder = 'Search cases or laws'
  $('#lookup').placeholder = 'Chinese title or code'
  $('#slider').ariaLabel = 'Income before the two deductions'
}
$('#lang').onclick = () => { localStorage.taxLang = t('en', 'zh'); location.reload() }
const data = await fetch('research.json').then(r => r.json()).catch(err => {
  $('#modeNote').textContent = t('無法載入研究資料，請重新整理。','Could not load data. Please reload.')
  throw err
})
const { cases, proofs, signals, index, points, invoices, counts } = data
const names = new Map(index.map(([code, title]) => [code, title]))
const lawURL = (code, n) => `https://law.moj.gov.tw/LawClass/${n ? 'LawSingle' : 'LawAll'}.aspx?pcode=${code}${n ? '&flno='+n : ''}`
const cite = (code, n) => `<a href="${lawURL(code,n)}" target="_blank" rel="noopener">${esc(names.get(code))} §${n} ↗</a>`
const direct = index.reduce((n,r) => n+r[5],0)
const totals = [
  [index.length, t('納入掃描的法規','Instruments scanned'), 'laws'],
  [index.reduce((n,r) => n+r[4],0), t('掃描條文','Articles scanned'), 'laws'],
  [direct + counts.extra, t('引用比對次數','Citation checks'), 'refs'],
  [cases.length, t('研究案例','Case studies'), 'results'],
  [Object.keys(proofs).length+signals.length, t('Lean 定理','Lean theorems'), 'method']
]
$('#stats').innerHTML = totals.map(([n,title,id]) => `<a href="#${id}"><b>${fmt(n)}</b>${title}</a>`).join('')
$('#scanSummary').textContent = t(
  `共比對 ${fmt(direct)} 次直接引用、${fmt(counts.extra)} 次簡稱或推定的法規內部引用。抽查 ${counts.history} 個舊版本，其中 ${counts.structured} 個能比對項、款。原始資料另列 ${counts.lint} 筆結構與用語警訊、${counts.revisions} 筆疑似移位及 ${counts.patterns} 筆舊稅率或連接詞線索。這些紀錄會重疊，含誤報，未逐筆建立定理。`,
  `Lean checked ${fmt(direct)} direct references and ${fmt(counts.extra)} aliases or inferred local references. Of ${counts.history} historical editions, ${counts.structured} preserve paragraph structure. The raw data also lists ${counts.lint} structural or wording flags, ${counts.revisions} possible moves and ${counts.patterns} rate or connective patterns. These can overlap and include false positives. Only selected flags have proofs.`)

// Each row has the input, then [taxable base, tax in cents, net change in cents] per scenario.
let mode = 0
const slider = $('#slider')
slider.max = points.length - 1
const drop = points.findIndex((p,i) => i > 0 && p[3] < points[i-1][3])
const recovery = points.find((p,i) => i > drop && p[3] >= 0)
slider.value = drop
const plot = $('#plot'), svg = $('#plot svg')
function chart() {
  const w = plot.clientWidth, small = w < 470, h = small ? 212 : 246
  const left = small ? 38 : 56, right = w-22, top = 25, bottom = h-30
  const x = a => left+(a-1600000)/240000*(right-left)
  const y = b => top+(mode ? (120000-b)/200000 : (60000-b)/150000)*(bottom-top)
  const line = (a,b,c,d,style='') => `<path d="M${a} ${b} L${c} ${d}" ${style}/>`
  const text = (a,b,label,anchor='middle',cls='') => `<text x="${a}" y="${b}" text-anchor="${anchor}" class="${cls}">${label}</text>`
  const offset = mode*3, amount = p => p[offset+3]/100
  const xy = p => `${x(p[0])},${y(amount(p))}`
  const axis = y(0), edge = x(points[drop-1][0]), end = x(recovery[0])
  const current = points[slider.value], cx=x(current[0]), cy=y(amount(current))
  const labels = mode ? [120,80,40,0,-40,-80] : [60,30,0,-30,-60,-90]
  let content = `<defs><pattern id="stripe" width="6" height="6" patternUnits="userSpaceOnUse" patternTransform="rotate(32)"><rect width="6" height="6" fill="#ffebe3"/><path d="M0 0V6" stroke="#f9ad94" stroke-width="2"/></pattern></defs>`
  for (const n of labels) {
    const v = y(n*1000)
    content += line(left,v,right,v,n ? 'class="grid"' : 'class="zero"') + text(left-8,v+4,n ? (n>0?'+':'')+(small?n+'k':fmt(n*1000)) : '0','end')
  }
  for (const n of [160,169,178,184]) {
    const v = x(n*10000)
    content += line(v,top,v,bottom,'class="grid"') + text(v,h-7,t(n+' 萬',(n/100).toFixed(2)+'M'))
  }
  if (!mode) {
    const loss = amount(points[drop])
    content += `<path d="M${edge} ${axis} V${y(loss)} L${end} ${axis} Z" fill="url(#stripe)"/>`
    content += text(edge-6,axis-14,t('排富門檻','Cutoff'),'end','cap') + text(end,axis-14,t('打平','Break-even'),'middle','cap')
    content += line(edge,axis,edge,y(loss),'class="drop"')
    content += text(edge+10,y(loss)+15,fmt(loss),'start','loss')
  }
  for (const segment of mode ? [points] : [points.slice(0,drop),points.slice(drop)]) {
    content += `<polyline points="${segment.map(xy).join(' ')}"/>`
  }
  content += `<circle cx="${edge}" cy="${axis}" r="4"/>`
  if (!mode) content += `<circle cx="${end}" cy="${axis}" r="4"/>`
  content += line(cx,top,cx,bottom,'class="guide"') + `<circle class="marker" cx="${cx}" cy="${cy}" r="6"/>`
  svg.setAttribute('viewBox',`0 0 ${w} ${h}`)
  svg.setAttribute('aria-label', t('相較於扣除前餘額 169 萬元的稅後所得增減','Net change from 1.69M before the two deductions'))
  svg.innerHTML = content
  $('#modeNote').textContent = [t('與 169 萬元時相比 · 租金與長照各扣 18 萬元，超過門檻全數取消','vs 1.69M · Two 180k deductions disappear at the cutoff'), t('修法假設 · 超過 169 萬後，每多 1 元少扣 1 元','Proposal · Withdraw one dollar per extra dollar past 1.69M'), t('對照組 · 不計這兩項扣除，與同條件下的 169 萬元相比','Control · No rent or care deduction, compared with 1.69M')][mode]
  $('figcaption').innerHTML = [t('扣除前餘額','Before relief'),t('應納稅額','Tax'),t('稅後增減','Net change')].map((label,i) => {
    const n = [current[0],current[offset+2]/100,amount(current)][i]
    return `<div>${label}<b class="${i===2 && n<0?'negative':''}">${i===2 && n>0?'+':''}${fmt(n)}</b></div>`
  }).join('')
  slider.setAttribute('aria-valuetext',fmt(current[0]))
  plot.onpointermove = plot.onpointerdown = e => {
    const v = 1600000 + (e.clientX-plot.getBoundingClientRect().left-left)/(right-left)*240000
    const closest = points.reduce((a,p,i) => Math.abs(v-p[0]) < Math.abs(v-points[a][0]) ? i : a,0)
    if (+slider.value !== closest) {slider.value=closest; chart()}
  }
}
slider.oninput = chart
document.querySelectorAll('#modes button').forEach((button,i,list) => button.onclick = () => {
  mode=i
  list.forEach((b,j) => b.setAttribute('aria-pressed',i===j))
  chart()
})
new ResizeObserver(chart).observe(plot)

function choices(id, options, select) {
  const parent = $(id)
  parent.innerHTML = options.map((label,i) => `<button aria-pressed="${!i}">${label}</button>`).join('')
  Array.from(parent.children).forEach((button,i,list) => button.onclick = () => {
    list.forEach((b,j) => b.setAttribute('aria-pressed', i===j))
    select(i)
  })
}
const kinds = {all:t('全部','All'),stale:t('引用錯位','Stale citations'),cliff:t('門檻效應','Thresholds'),reading:t('解讀差異','Readings'),control:t('對照驗證','Controls'),proposal:t('修法假設','Proposal')}
const topics = Object.keys(kinds)
cases.sort((a,b) => topics.indexOf(a.kind) - topics.indexOf(b.kind))
function invoiceBand() {
  const first = invoices.indexOf(false), last = invoices.lastIndexOf(false)
  const yes = t('符合','Pass')
  return `<figure class="invoice"><figcaption>${t('票載銷售額 → 第 16 條第 2 款金額測試（每格 20 元）','Sales on invoice → §16 item 2 test ($20 steps)')}</figcaption>
    <div style="grid-template-columns:${first}fr ${last-first+1}fr ${invoices.length-last-1}fr">
      <span>${yes}<br>≤ ${fmt((first-1)*20)}</span><span>${t('不符合','Fail')}<br>${fmt(first*20)} – ${fmt(last*20)}</span><span>${yes}<br>≥ ${fmt((last+1)*20)}</span>
    </div></figure>`
}
const empty = `<p>${t('沒有符合的結果。請換個關鍵字或篩選條件。','No results. Try another keyword or filter.')}</p>`
let kind='all'
function renderCases() {
  const q = $('#search').value.trim().toLowerCase()
  $('#cases').innerHTML = cases.map(({kind:k,title,body,ids,refs,archive}) => {
    if (kind!=='all' && kind!==k) return ''
    const laws = refs.map(([c,n])=>`${names.get(c)} 第${n}條`)
    if (![...title,...body,...ids,...laws].join(' ').toLowerCase().includes(q)) return ''
    return `<details id="${ids[0]}"><summary><span class="tag ${k}">${kinds[k]}</span><b>${pick(title)}</b><span class="law">${laws[0]}</span></summary>
      <div class="inside"><p>${pick(body)}</p>
      ${ids[0]==='invoice_gap' ? invoiceBand() : ''}
      ${archive ? `<blockquote class="archive"><a href="${archive.url}" target="_blank" rel="noopener">${t('舊版','Historical')} · ${archive.date.replace(/(....)(..)(..)/,'$1-$2-$3')} · §${archive.article} ↗</a><br>${esc(archive.quote)}</blockquote>` : ''}
      ${refs.map(([c,n,s])=>`<blockquote>${cite(c,n)}<br>${esc(s)}</blockquote>`).join('')}
      <h3>${t('Lean 定理','Lean theorems')} · ${ids.length}</h3>${ids.map(id=>`<pre>${esc(proofs[id])}</pre>`).join('')}
      <a href="#${ids[0]}">${t('本案連結','Permalink')} #</a>　<a href="tax-lean.zip" download>${t('下載定義與證明','Source and proofs')} ↓</a></div></details>`
  }).join('') || empty
}
choices('#types', topics.map(k=>`${kinds[k]} <small>${k==='all' ? cases.length : cases.filter(c=>c.kind===k).length}</small>`), i=>{kind=topics[i]; renderCases()})
$('#search').oninput = renderCases
renderCases()

const comments = {
  G0340156:t('第一款之後並列第六款，快照只有五款。這項匯回優惠有期限，須按適用年度回查。','The second item cited is 6, but the current list ends at 5. Check the version for the repatriation window.'),
  G0340115:t('仍引用已刪除的股東可扣抵稅額帳戶規定。需另查舊年度案件。','The shareholder credit reference is deleted. Check legacy tax years.'),
  G0340028:t('授權依據寫第 13 項，快照僅有 12 項。末項有扣繳率文字，不能直接推論授權消失。','Paragraph 13 is missing. Paragraph 12 mentions withholding rates. This does not establish loss of authority.'),
  G0340049:t('境內佣金扣繳準則引用的施行細則第 85 條已刪除。不代表免扣繳。','The commission rule names a deleted article. This does not establish a withholding exemption.'),
  G0340051:t('查核準則要求通知的第 10 款，在快照的第 2 項僅列至第 8 款。須區分所得年度。','The audit notice cites item 10. The current list ends at 8. Check the income year.'),
  G0340092:t('施行細則定義「娛樂場所」，但印花稅法第 5 條只列至第 5 款。','The definition of entertainment venues refers to a sixth item where the list ends at five.'),
  G0350046:t('先行驗放引用的第 5 條之 1 未列於這版關稅法。須再查移列及其他依據。','The release provision cites an absent article. Check possible renumbering and other authority.')
}
const readings = {
  missing_G0340003_24_4:t('第 3 項有兩種官方文本。2011 年<a href="https://www.president.gov.tw/PORTALS/0/BULLETINS/PAPER/PDF/6959-21.PDF#page=2">總統府公報第 2 頁</a>與全國法規資料庫寫「選擇依項規定」，<a href="https://law-out.mof.gov.tw/LawContent.aspx?id=FL005935">財政部法規系統</a>寫「選擇依前項規定」。實施辦法第 6 條明指第 2 項。差一個「前」字，不能據此推論十年限制失效。','Paragraph 3 differs by one character. The <a href="https://www.president.gov.tw/PORTALS/0/BULLETINS/PAPER/PDF/6959-21.PDF#page=2">2011 gazette, PDF p. 2</a> and MOJ have 選擇依項規定. The <a href="https://law-out.mof.gov.tw/LawContent.aspx?id=FL005935">Ministry of Finance</a> has 選擇依前項規定. Article 6 of the implementing rules points to paragraph 2. This does not negate the ten-year restriction.'),
  bounds_G0340003_14_0:t('「未達」與「超過」之間有等號問題，但這裡算的是退職所得各段的部分金額。不能推論整筆免稅。','The words omit equality but describe slices of retirement income. They do not exempt the whole payment.'),
  compare_G0340116_5_0:t('正數與負數出現在多個計算步驟。零餘額不會多出可計入的金額。','Positive and negative amounts occur at different stages. A zero balance adds nothing.'),
  retired_G0340001_5_1_G0380207:t('保密規定清單同時列出已廢止的電子票證法規及電子支付機構管理條例。須查制度整併後的適用範圍。','The list names both the repealed stored-value law and the electronic payment act. Check the scope after consolidation.'),
  retired_G0340023_8_0_A0030024:t('不得提獎的限制仍提到舊法。可能仍須處理舊案。','A restriction on rewards still names the former law. Legacy cases may matter.'),
  retired_G0340009_6_0_J0040016:t('簽證查核清單仍列已廢止法規，未指定適用年度。','The audit checklist names a repealed law without specifying a tax year.'),
  retired_G0340120_13_0_J0040016:t('避免重複抵減的限制仍指向舊法。須查抵減所屬年度。','A double-credit bar names the former act. Check the credit year.'),
  retired_G0340097_10_0_D0070081:t('這裡定義過去興建的國民住宅，舊法仍可識別既有住宅。','The old definition can still identify existing housing.')
}
const related = {
  bounds_G0340030_23_0:'useful_life_hole', bounds_G0340051_77_1:'useful_life_hole',
  compare_G0340131_7_0:'shipping_zero', compare_G0340116_18_0:'shortfall_tie',
  compare_G0340119_3_0:'interest_tie', compare_G0340131_5_0:'interest_tie',
  compare_G0350010_71_0:'flight_boundary', compare_G0350074_18_0:'flight_boundary',
  compare_G0340146_9_0:'fx_asymmetry'
}
const group = s => !s.core ? 2 : s.reason==='retired' ? 3 : s.label ? 4 : comments[s.src] ? 0 : 1
const reasons = {absent:t('無此條','Absent'),deleted:t('已刪除','Deleted'),paragraph:t('無此項','Paragraph'),item:t('無此款','Item'),retired:t('舊法名','Former law'),bounds:t('門檻','Bounds'),compare:t('比較','Comparison'),missing:t('疑漏字','Missing text')}
function renderRefs(i) {
  $('#signals').innerHTML = signals.filter(s=>group(s)===i).map(s=>{
    const dest=s.label || `${names.get(s.dest)} §${s.to}${s.para?` (${s.para})`:''}${s.item?t(` 第${s.item}款`,` item ${s.item}`):''}`
    const study=cases.find(c=>c.ids[0]===related[s.id])
    const note = study ? `<a href="#${study.ids[0]}">${pick(study.title)} ↑</a>` : readings[s.id] || (!s.label && comments[s.src]) || (s.core ? t('原文提到舊時期或已核准的事項。先排除歷史引用。','Prior periods or approvals are relevant. Excluded as historical.') : t('延伸範圍。可能有斷詞、過渡規定等情形，未作法律判定。','Wider sample. Segmentation and transitional provisions remain unchecked.'))
    const target=s.to ? cite(s.dest,s.to) : s.dest ? `<a href="${lawURL(s.dest)}" target="_blank" rel="noopener">${esc(s.label)} ↗</a>` : ''
    return `<details id="${s.id}"><summary><span class="tag ${i?'':'cliff'}">${reasons[s.reason]}</span><b>${esc(names.get(s.src))} §${s.article}</b><span class="target">→ ${esc(dest)}</span></summary><div class="inside"><p>${note}</p><blockquote>${esc(s.quote)}</blockquote>${cite(s.src,s.article)} ${target?'→ '+target:''}<pre>${s.id}</pre><a href="#${s.id}">${t('本案連結','Permalink')} #</a></div></details>`
  }).join('')
}
choices('#groups',[t('待釐清','Review'),t('歷史引用','Historical'),t('延伸範圍','Wider corpus'),t('已廢止法名','Repealed titles'),t('文字與邊界','Wording and bounds')].map((s,i)=>`${s} <small>${signals.filter(r=>group(r)===i).length}</small>`),renderRefs)
renderRefs(0)

const pageSize=12
let scope=0
function catalog(page=0) {
  const q=$('#lookup').value.trim().toLowerCase()
  const rows=index.filter(([c,n,core,law]) => [true,core&&law,core&&!law,!core][scope] && (n+c).toLowerCase().includes(q))
  const count=Math.ceil(rows.length/pageSize)
  $('#catalog').innerHTML = rows.length ? `<div class="row head"><span>${t('法規名稱','Title')}</span><span>${t('條文','Articles')}</span><span>${t('直接引用','Citations')}</span><span>${t('模型案例','Cases')}</span></div>` + rows.slice(page*pageSize,(page+1)*pageSize).map(([c,n,,,articles,checks])=>{
    const matches=cases.filter(item=>item.refs.some(([code])=>c===code))
    return `<div class="row"><a href="${lawURL(c)}" target="_blank" rel="noopener">${esc(n)} ↗</a><span>${articles}</span><span>${checks}</span><span>${matches.length?`<a href="#results" data-law="${esc(n)}">${matches.length} ↑</a>`:'·'}</span></div>`
  }).join('') : empty
  $('#pages').innerHTML = count ? `<button ${page?'':'disabled'} aria-label="Previous">←</button> ${page+1} / ${count}　(${fmt(rows.length)}) <button ${page+1<count?'':'disabled'} aria-label="Next">→</button>` : ''
  $('#pages').querySelectorAll('button').forEach((b,i)=>b.onclick=()=>{catalog(page+(i?1:-1)); $('#laws').scrollIntoView()})
  $('#catalog').querySelectorAll('[data-law]').forEach(a=>a.onclick=()=>{$('#search').value=a.dataset.law; $('#types button').click()})
}
choices('#scope',[t('全部','All'),t('核心法律','Core acts'),t('核心命令','Core orders'),t('延伸範圍','Wider corpus')],i=>{scope=i; catalog()})
$('#lookup').oninput=()=>catalog()
catalog()
function navigate(id) {
  if (/^round[23]$/.test(id)) {
    history.replaceState(null, '', '#results')
    id='results'
  }
  if (topics.includes(id)) {
    $('#search').value=''
    $('#types').children[topics.indexOf(id)].click()
    $('#results h3').scrollIntoView()
    return
  }
  if (cases.some(c=>c.ids[0]===id) && !document.getElementById(id)) {$('#search').value=''; $('#types button').click()}
  const hit=signals.find(s=>s.id===id)
  if (hit) $('#groups').children[group(hit)].click()
  const el=document.getElementById(id)
  if (el?.tagName==='DETAILS') el.open=true
  el?.scrollIntoView()
}
document.addEventListener('click',e=>{
  const a=e.target.closest('a[href^="#"]')
  if (a && a.hash && a.hash===location.hash) navigate(a.hash.slice(1))
})
window.onhashchange=()=>navigate(location.hash.slice(1))
if (location.hash) navigate(location.hash.slice(1))
