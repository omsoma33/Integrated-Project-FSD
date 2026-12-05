// Feature 1: mobile menu
const menuBtn = document.getElementById('menuBtn'), nav = document.getElementById('nav');
menuBtn.addEventListener('click', () => { const o = nav.classList.toggle('open'); menuBtn.setAttribute('aria-expanded', o); });

// Feature 2: dark-mode toggle (remembered; storage may be unavailable)
const root = document.documentElement;
try { if (localStorage.getItem('theme') === 'dark') root.setAttribute('data-theme', 'dark'); } catch (e) {}
document.getElementById('themeBtn').addEventListener('click', () => {
  const dark = root.getAttribute('data-theme') !== 'dark';
  dark ? root.setAttribute('data-theme', 'dark') : root.removeAttribute('data-theme');
  try { localStorage.setItem('theme', dark ? 'dark' : 'light'); } catch (e) {}
});

// Feature 3: tabs (normalisation steps)
document.querySelectorAll('.tab-btn').forEach(btn => btn.addEventListener('click', () => {
  document.querySelectorAll('.tab-btn').forEach(b => { b.classList.remove('active'); b.setAttribute('aria-selected', 'false'); });
  document.querySelectorAll('.tab-panel').forEach(p => p.classList.remove('active'));
  btn.classList.add('active'); btn.setAttribute('aria-selected', 'true');
  document.getElementById(btn.dataset.tab).classList.add('active');
}));

// Feature 4: show / hide query output
document.querySelectorAll('.toggle-output').forEach(btn => btn.addEventListener('click', () => {
  const box = document.getElementById(btn.dataset.target);
  box.hidden = !box.hidden;
  btn.textContent = box.hidden ? 'Show output' : 'Hide output';
  btn.setAttribute('aria-expanded', String(!box.hidden));
}));

// Feature 5: search + filter on the project data (REPORTS rows: id, type, item, category, location, date)
const tbody = document.querySelector('#dataTable tbody');
if (tbody && typeof REPORTS !== 'undefined') {
  const q = document.getElementById('q'), typeSel = document.getElementById('typeSel'), catSel = document.getElementById('catSel'), count = document.getElementById('count');
  const LIMIT = 50;
  function render() {
    const term = q.value.trim().toLowerCase();
    const rows = REPORTS.filter(r =>
      (!typeSel.value || r[1] === typeSel.value) &&
      (!catSel.value || r[3] === catSel.value) &&
      (!term || r.some(v => v !== null && String(v).toLowerCase().includes(term))));
    tbody.innerHTML = '';
    rows.slice(0, LIMIT).forEach(r => {
      const tr = document.createElement('tr');
      r.forEach(v => { const td = document.createElement('td'); td.textContent = v === null ? 'NULL' : v; tr.appendChild(td); });
      tbody.appendChild(tr);
    });
    count.textContent = 'Showing ' + Math.min(LIMIT, rows.length) + ' of ' + rows.length + ' matching reports';
  }
  [q, typeSel, catSel].forEach(el => el.addEventListener('input', render));
  render();
}
