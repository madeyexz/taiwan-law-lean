const $ = selector => document.querySelector(selector)
const federalRaw = (localStorage.federalLang || '').toLowerCase()
const zh = federalRaw === 'zh' || federalRaw === 'zh-tw' || federalRaw === 'zh-hant' || federalRaw === 'zh-hant-tw'
const t = (en, cn) => zh ? cn : en
const esc = s => String(s).replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;')
const fmt = n => n.toLocaleString('en-US')
if (zh) {
  document.documentElement.lang = 'zh-Hant'
  document.querySelectorAll('[data-zh]').forEach(el => el.textContent = el.dataset.zh)
  for (const [id, text] of [['search','搜尋案例或條號'], ['lookup','搜尋原文或條號'], ['titleSearch','編號或英文名稱']]) {
    $('#'+id).placeholder = $('#'+id).ariaLabel = text
  }
}
$('#lang').onclick = () => { localStorage.federalLang = t('zh','en'); location.reload() }
async function load(path) {
  const r = await fetch(path)
  if (!r.ok) throw Error(`${path}: ${r.status}`)
  return r.text()
}
const [{cases, proofs, series, sources}, flags] = await Promise.all([
  load('research.json').then(JSON.parse), load('flags.jsonl').then(s => s.trim().split('\n').map(JSON.parse))
]).catch(e => {
  $('#load').textContent = t('Cannot load the study. Reload or rebuild the data.', '載入失敗，請重新整理或重新建置資料。')
  throw e
})
$('#load').hidden = true
const titles = sources.titles
const sum = key => titles.reduce((n, row) => n + row[key], 0)
const totals = [
  [titles.filter(r => r.sections).length, t('Titles scanned','掃描編數'), 'laws'],
  [sum('sections'), t('Section entries','節點數'), 'laws'],
  [sum('refs'), t('Citation checks','引用比對'), 'refs'],
  [sum('pairs'), t('Length pairs','長度配對'), 'refs'],
  [cases.length, t('Case studies','研究案例'), 'results']
]
$('#stats').innerHTML = totals.map(([n,label,id]) => `<a href="#${id}"><b>${fmt(n)}</b>${label}</a>`).join('')
const witnesses = flags.filter(f => f.proof).length
const rules = Object.keys(proofs).length - witnesses
$('#scope').textContent = t(
  `Lean checked ${rules} rule theorems and ${witnesses} specific scan results. Two FAA cases also compare the text with January 1, 2024. The chart uses Lean’s calculations for every whole minute from 0 through 300.`,
  `Lean 驗證了 ${rules} 個規則定理與 ${witnesses} 筆掃描結果。兩個 FAA 案例另比對 2024 年 1 月 1 日版本。圖表來自 Lean 計算的第 0 到 300 分鐘逐分鐘數值。`)

let mode = 0
const slider = $('#slider'), plot = $('#plot'), svg = $('#plot svg')
function draw() {
  const rows = series[mode], minute = Number(slider.value), [amount, chart] = rows[minute]
  const w = plot.clientWidth, h = w < 450 ? 190 : 226, left = 51, right = w-16, bottom = h-28
  const x = i => left + i / (rows.length-1) * (right-left)
  const y = a => bottom - a / rows.at(-1)[0] * (bottom-36)
  let steps = `M${left} ${bottom}`, content = ''
  for (const [i,[value]] of rows.entries()) {
    if (i && value !== rows[i-1][0]) steps += `H${x(i)}V${y(value)}`
  }
  steps += `H${right}`
  content += `<path class="shade" d="${steps}V${bottom}Z"/>`
  for (const a of new Set(rows.map(r => r[0]))) {
    content += `<text x="${left-8}" y="${y(a)+4}" text-anchor="end">$${fmt(a)}</text><path class="grid" d="M${left} ${y(a)}H${right}"/>`
  }
  for (let i=0; i<=300; i+=60) content += `<text x="${x(i)}" y="${h-7}" text-anchor="middle">${i}</text><path class="grid" d="M${x(i)} 36V${bottom}"/>`
  const cx = x(minute), cy = y(amount)
  svg.setAttribute('viewBox', `0 0 ${w} ${h}`)
  svg.setAttribute('aria-label', t(`Minimum at ${minute} minutes: $${fmt(amount)}`, `晚到 ${minute} 分鐘：最低 ${fmt(amount)} 美元`))
  svg.innerHTML = content + `<path class="step" d="${steps}"/><path class="guide" d="M${cx} 27V${bottom}"/>
    <circle class="marker" cx="${cx}" cy="${cy}" r="6"/>
    <text class="loss" x="${Math.min(w-45,cx)}" y="17" text-anchor="middle">${minute} ${t('min','分鐘')}</text>`
  $('#modeNote').textContent = mode ? t('$600 fare · Departure from a U.S. airport · 4-hour cutoff','600 美元票價 · 美國機場出發 · 4 小時分界') : t('$600 fare · U.S. interstate flight · 2-hour cutoff','600 美元票價 · 美國州際航班 · 2 小時分界')
  $('figcaption').innerHTML = `<div>${t('Planned delay','預定晚到')}<b>${minute} ${t('min','分鐘')}</b></div>
    <div>${t('Rule','條文')} § 250.5<b>$${fmt(amount)}</b></div><div>${t('Chart reading','簡表讀法')} § 250.9<b class="${amount !== chart ? 'negative' : ''}">$${fmt(chart)}</b></div>`
}
slider.oninput = draw
plot.onclick = e => {
  slider.value = Math.round((e.clientX - plot.getBoundingClientRect().left - 51) * 300 / (plot.clientWidth-67))
  draw()
}
document.querySelectorAll('#modes button').forEach((b,i,list) => b.onclick = () => {
  mode = i
  list.forEach(btn => btn.ariaPressed = String(btn === b))
  slider.value = series[mode].findIndex(([a,b]) => a !== b)
  draw()
})
new ResizeObserver(draw).observe(plot)
draw()

const label = (title, section) => `${title} CFR § ${esc(section)}`
const url = (title, section, date=sources.date) => `https://www.ecfr.gov/on/${date}/title-${title}` + (section ? `/section-${encodeURIComponent(section)}` : '')
function citation(key) {
  const [section, title, old] = key.split('/').reverse()
  const date = old ? '2024-01-01' : sources.date
  const xml = `https://www.ecfr.gov/api/versioner/v1/full/${date}/title-${title}.xml?section=${encodeURIComponent(section)}`
  return `<a href="${url(title,section,date)}" target="_blank" rel="noopener">${label(title,section)} · ${date} ↗</a>
    · <a href="${xml}" target="_blank" rel="noopener">XML ↗</a>`
}
const proof = id => `<pre>${esc(proofs[id])}</pre>`
const empty = `<p class="empty">${t('No matches. Try a different search or filter.', '查無結果，請更改關鍵字或篩選條件。')}</p>`
const names = {all:t('All','全部'), reading:t('Thresholds','門檻'), units:t('Units','單位'), stale:t('Stale citations','引用失效'),
  control:t('Controls','對照'), length:t('Lengths','長度'), reserved:t('Reserved','保留'), missing:t('Unmatched','查無條號')}
const tag = kind => `<span class="tag ${kind}">${names[kind]}</span>`
function filters(selector, kinds, items, selected, choose) {
  $(selector).innerHTML = kinds.map(k => `<button aria-pressed="${k===selected}">${names[k]} <small>${fmt(items.filter(r => k==='all'||r.kind===k).length)}</small></button>`).join('')
  $(selector).querySelectorAll('button').forEach((btn,i) => btn.onclick = () => {
    $(selector).querySelectorAll('button').forEach(b => b.ariaPressed = String(b===btn))
    choose(kinds[i])
  })
}
const query = selector => $(selector).value.toLowerCase().replaceAll('§','').replaceAll(/\s+/g,' ').trim()
let type = 'all'
function showCases() {
  const q = query('#search')
  $('#cases').innerHTML = cases.filter(c => (type==='all'||c.kind===type) &&
    [...c.title,...c.body,...c.ids,...c.quotes.flatMap(([k,s])=>[k.replace('/',' CFR '),s])].join(' ').toLowerCase().includes(q))
    .map(c => `<details id="${c.ids[0]}"><summary>${tag(c.kind)}<b>${esc(t(...c.title))}</b><span class="law">${label(...c.quotes[0][0].split('/'))}</span></summary>
      <div class="inside"><p>${esc(t(...c.body))}</p>${c.quotes.map(([key,s])=>`<blockquote>${citation(key)}<br>${esc(s)}</blockquote>`).join('')}
      <h4>${t('Lean proof','Lean 證明')}</h4>${c.ids.map(proof).join('')}</div></details>`).join('') || empty
}
function resetCases() {
  type = 'all'
  $('#search').value = ''
  filters('#types', ['all','reading','units','stale','control'], cases, type, k => { type=k; showCases() })
  showCases()
}
$('#search').oninput = showCases
resetCases()
function go() {
  const hash = location.hash.slice(1)
  const item = cases.find(c=>c.ids.includes(hash))
  if (item) {
    resetCases()
    const el = document.getElementById(item.ids[0])
    el.open = true
    el.scrollIntoView()
  } else document.getElementById(hash)?.scrollIntoView()
}
window.onhashchange = go
document.querySelectorAll('.lead a,.highlights a').forEach(a=>a.onclick = () => { if (location.hash===a.hash) go() })

let group = 'length', page = 0
const size = 8
const units = {inch:'in', foot:'ft', yard:'yd', mile:'mi'}
const measurement = r => `${r.digits/10**r.places} ${units[r.unit] || r.unit}`
function showFlags() {
  const q = query('#lookup')
  const rows = flags.filter(f => f.kind===group && `${f.title} CFR ${f.src} ${f.target||''} CFR ${f.dest||''} ${f.quote}`.toLowerCase().includes(q))
  $('#signals').innerHTML = rows.slice(page*size, (page+1)*size).map(f => {
    const pair = f.kind==='length'
    const dest = pair ? `${measurement(f.a)} / ${measurement(f.b)}` : `→ ${label(f.target,f.dest)}`
    return `<details><summary>${tag(f.kind)}<b>${label(f.title,f.src)}</b><span class="target">${dest}</span></summary>
      <div class="inside"><blockquote>${citation(`${f.title}/${f.src}`)}<br>${esc(f.quote)}</blockquote>
      ${pair ? '' : citation(`${f.target}/${f.dest}`)}${f.proof ? proof(f.proof) : ''}</div></details>`
  }).join('') || empty
  $('#pages').innerHTML = rows.length ? `<span>${page*size+1}–${Math.min(rows.length,(page+1)*size)} / ${fmt(rows.length)}</span>
    <button ${page===0?'disabled':''}>← ${t('Previous','上頁')}</button><button ${(page+1)*size>=rows.length?'disabled':''}>${t('Next','下頁')} →</button>` : ''
  document.querySelectorAll('#pages button').forEach((b,i)=>b.onclick = ()=>{page += i ? 1 : -1; showFlags(); $('#refs').scrollIntoView()})
}
filters('#groups',['length','reserved','missing'],flags,group,k=>{group=k; page=0; showFlags()})
$('#lookup').oninput = () => {page=0; showFlags()}
showFlags()
function showTitles() {
  const q = query('#titleSearch')
  const rows = titles.filter(r => /^\d+$/.test(q) ? String(r.title)===q : r.name.toLowerCase().includes(q))
  $('#catalog').innerHTML = `<div class="row head"><span>${t('Title','編名')}</span><span>${t('Sections','節點')}</span><span>${t('Citations','引用')}</span><span>${t('Lengths','長度')}</span></div>` +
    (rows.map(r => `<div class="row">${r.sections ? `<a href="${url(r.title)}" target="_blank" rel="noopener">${r.title} · ${esc(r.name)} ↗</a>` : '<span>35 · Reserved</span>'}
      <span>${fmt(r.sections)}</span><span>${fmt(r.refs)}</span><span>${fmt(r.pairs)}</span></div>`).join('') || empty)
  $('#catalog').scrollTop = 0
}
$('#titleSearch').oninput = showTitles
showTitles()
go()
