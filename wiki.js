const $=s=>document.querySelector(s)
const current=document.body.dataset.page
// Keep bookmarks from the original single-page preview working.
if(current==='home'){
  const legacy=wikiIndex.find(p=>p.id===location.hash.slice(1))
  if(legacy)location.replace(legacy.file)
}
document.querySelectorAll('main img:not(.art img)').forEach(img=>{
  img.tabIndex=0
  img.setAttribute('role','button')
  img.onclick=()=>{
    $('#photo-preview img').src=img.src
    $('#photo-preview p').textContent=img.alt
    $('#photo-preview').showModal()
  }
  img.onkeydown=e=>{if(e.key==='Enter')img.click()}
})

$('#photo-preview').onclick=()=>$('#photo-preview').close()

const warning=$('#download-warning')
const understood=$('#understand')
const confirmDownload=$('#confirm-download')
let selectedFile=null
function resetDownload(){
  understood.checked=false
  confirmDownload.disabled=true
  selectedFile=null
}
warning.addEventListener('close',resetDownload)
window.addEventListener('pagehide',()=>{
  warning.close()
  resetDownload()
})
$('#cancel-download').onclick=()=>warning.close()
understood.onchange=()=>{confirmDownload.disabled=!understood.checked}
confirmDownload.onclick=()=>{
  if(!warning.open || !understood.checked || !selectedFile)return
  const url=selectedFile
  resetDownload()
  warning.close()
  location.assign(url)
}
document.querySelectorAll('button[data-download]').forEach(button=>{
  button.onclick=()=>{
    resetDownload()
    selectedFile=button.dataset.download
    const [tag,name]=selectedFile.split('/').slice(-2)
    $('#selected-file').textContent=name+' · '+tag
    warning.showModal()
  }
  button.disabled=false
})
const theme=$('#theme')
const root=document.documentElement
function applyTheme(value){
  if(value==='dark'||value==='light')root.dataset.theme=value
  else delete root.dataset.theme
  theme.value=root.dataset.theme||'device'
  theme.parentElement.title='Colour theme · '+theme.selectedOptions[0].text
}
applyTheme(root.dataset.theme)
theme.onchange=()=>{
  applyTheme(theme.value)
  try {
    if(theme.value==='device')localStorage.removeItem('wiki-theme')
    else localStorage.setItem('wiki-theme',theme.value)
  } catch {}
}
window.addEventListener('storage',event=>{
  if(event.key==='wiki-theme'||event.key===null)applyTheme(event.newValue)
})
$('#random').onclick=()=>{
  const choices=wikiIndex.slice(5).filter(page=>page.id!==current)
  location.href=choices[Math.floor(Math.random()*choices.length)].file
}
const input=$('input'), results=$('#results')
const normalize=s=>s.toLowerCase().replace(/[^a-z0-9]/g,'')
const entries=wikiIndex.map(page=>({
  ...page, heading:normalize(page.title+' '+page.name), body:normalize(page.text)
}))
function search(){
  const words=input.value.trim().split(/\s+/).map(normalize).filter(Boolean)
  const hits=entries.map(page=>{
    let score=0
    for(const word of words){
      if(page.heading.includes(word))score+=5
      else if(page.body.includes(word))score++
      else return null
    }
    return {page,score}
  }).filter(Boolean).sort((a,b)=>b.score-a.score)
  results.replaceChildren()
  for(const {page} of hits.slice(0,7)){
    const a=document.createElement('a')
    a.href=page.file
    a.textContent=page.name
    results.append(a)
  }
  if(!hits.length)results.textContent='No matching articles'
  results.hidden=false
}
input.onfocus=input.oninput=input.onclick=search
document.addEventListener('keydown',e=>{
  if(document.querySelector('dialog[open]'))return
  if(e.key==='/'&&document.activeElement!==input){e.preventDefault();input.focus()}
  if(e.key==='Escape'){results.hidden=true;input.blur()}
  if(e.key==='Enter'&&e.target===input)results.querySelector('a')?.click()
})
document.addEventListener('click',e=>{
  if(e.target!==input)results.hidden=true
  if(results.contains(e.target)){input.value='';input.blur()}
})
$('.search').onfocusout=e=>{if(!$('.search').contains(e.relatedTarget))results.hidden=true}

