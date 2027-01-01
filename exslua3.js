(() => {
  const box = document.getElementById('xl-query')
  const groups = Array.from(document.querySelectorAll('.xl-group'))
  const total = document.getElementById('xl-total')
  const normalize = s => s.toLowerCase().replace(/[^a-z0-9]/g, '')
  function filter() {
    const terms = box.value.trim().split(/\s+/).map(normalize)
    let count = 0
    for (const group of groups) {
      let visible = 0
      const heading = normalize(group.querySelector('h3').textContent)
      for (const entry of group.querySelectorAll('.xl-entry')) {
        const text = heading + normalize(entry.textContent)
        entry.hidden = !terms.every(w => text.includes(w))
        if (!entry.hidden) visible += entry.querySelectorAll('[data-call]').length
      }
      group.hidden = !visible
      count += visible
    }
    total.textContent = count ? count + (count === 1 ? ' call' : ' calls') : 'No matches. Try a shorter name.'
  }
  function clear() { box.value = ''; filter() }
  document.querySelector('.xl-search').hidden = false
  box.addEventListener('input', filter)
  box.addEventListener('keydown', e => {
    if (e.key === 'Escape') clear()
    e.stopPropagation()
  })
  document.getElementById('xl-reset').onclick = () => { clear(); box.focus() }
  document.querySelectorAll('.xl-jumps a').forEach(link => link.addEventListener('click', clear))
  window.addEventListener('hashchange', () => {
    if (/^#(exs-|group-)/.test(location.hash)) {
      clear()
      document.getElementById(location.hash.slice(1))?.scrollIntoView()
    }
  })
  for (const button of document.querySelectorAll('.xl-copy')) {
    button.hidden = false
    button.onclick = async () => {
      const code = button.closest('.xl-snippet').querySelector('code')
      try {
        await navigator.clipboard.writeText(code.textContent)
        button.textContent = 'Copied'
      } catch {
        const range = document.createRange()
        range.selectNodeContents(code)
        const selection = window.getSelection()
        selection.removeAllRanges()
        selection.addRange(range)
        button.textContent = 'Selected · copy now'
      }
      setTimeout(() => { button.textContent = 'Copy' }, 2400)
    }
  }
})()
