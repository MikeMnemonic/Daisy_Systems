// The sheet list starts closed on a phone.
const list = document.querySelector('.index details');
if (list && matchMedia('(max-width:60rem)').matches) list.open = false;

// Chapter 3: one picture at a time. Without script all four are shown.
for (const box of document.querySelectorAll('.stages')) {
  const plates = [...box.querySelectorAll('.plate')], set = document.createElement('fieldset');
  set.innerHTML = '<legend>The same gates, as the decoder learned</legend>';
  const show = k => plates.forEach((p, i) => { p.classList.toggle('on', i === k); set.children[i + 1].setAttribute('aria-pressed', i === k); });
  box.dataset.labels.split('|').forEach((t, k) => { const b = document.createElement('button'); b.type = 'button'; b.textContent = t; b.onclick = () => show(k); set.append(b); });
  plates.forEach(p => p.querySelector('img').loading = 'eager');
  box.prepend(set); box.classList.add('live'); show(0);
}

// The gallery's viewer: wheel, pinch, drag, keys. Without script a click opens the SVG itself.
const links = [...document.querySelectorAll('a.sheet')];
if (links.length && 'showModal' in HTMLDialogElement.prototype) {
  const d = document.createElement('dialog'); d.className = 'viewer';
  d.innerHTML = '<div class="pan"></div><div class="bar"><b></b><button data-k="p" aria-label="Previous drawing">‹</button><button data-k="n" aria-label="Next drawing">›</button>' +
    '<button data-k="-" aria-label="Zoom out">−</button><button data-k="+" aria-label="Zoom in">+</button><button data-k="0">Fit</button><button data-k="x">Close</button></div>';
  document.body.append(d);
  const pan = d.querySelector('.pan'), name = d.querySelector('b'), BAR = 64;
  let img, at = 0, x = 0, y = 0, w = 1, fitW = 1, ratio = 1;
  const draw = () => { img.style.left = x + 'px'; img.style.top = y + 'px'; img.style.width = w + 'px'; };
  const fit = () => { const W = innerWidth, H = innerHeight - BAR; w = fitW = Math.min(W, H / ratio) * .98; x = (W - w) / 2; y = BAR + (H - w * ratio) / 2; draw(); };
  const zoom = (f, cx = innerWidth / 2, cy = innerHeight / 2) => { const n = Math.min(Math.max(w * f, fitW * .7), fitW * 14); f = n / w; x = cx - (cx - x) * f; y = cy - (cy - y) * f; w = n; draw(); };
  const open = k => { at = (k + links.length) % links.length; const a = links[at]; name.textContent = a.dataset.title; pan.textContent = '';
    img = new Image(); img.alt = a.dataset.title; img.draggable = false; const t = a.querySelector('img'); ratio = t.naturalHeight / t.naturalWidth || t.height / t.width;
    img.src = a.href; pan.append(img); if (!d.open) d.showModal(); fit(); };
  const act = { p: () => open(at - 1), n: () => open(at + 1), '-': () => zoom(1 / 1.4), '+': () => zoom(1.4), 0: fit, x: () => d.close() };
  links.forEach((a, k) => a.addEventListener('click', e => { if (e.ctrlKey || e.metaKey || e.shiftKey) return; e.preventDefault(); open(k); }));
  d.addEventListener('click', e => { const b = e.target.closest('button'); if (b) act[b.dataset.k](); });
  d.addEventListener('close', () => links[at].focus());
  pan.addEventListener('wheel', e => { e.preventDefault(); zoom(Math.exp(-e.deltaY * .0015), e.clientX, e.clientY); }, { passive: false });
  const down = new Map();
  pan.addEventListener('pointerdown', e => { pan.setPointerCapture(e.pointerId); down.set(e.pointerId, e); });
  pan.addEventListener('pointermove', e => { const o = down.get(e.pointerId); if (!o) return;
    if (down.size === 1) { x += e.clientX - o.clientX; y += e.clientY - o.clientY; draw(); }
    else { const other = [...down.values()].find(v => v.pointerId !== e.pointerId), gap = v => Math.hypot(v.clientX - other.clientX, v.clientY - other.clientY);
      if (gap(o)) zoom(gap(e) / gap(o), other.clientX, other.clientY); }
    down.set(e.pointerId, e); });
  for (const t of ['pointerup', 'pointercancel']) pan.addEventListener(t, e => down.delete(e.pointerId));
  addEventListener('resize', () => d.open && fit());
  d.addEventListener('keydown', e => { const step = { ArrowLeft: [80, 0], ArrowRight: [-80, 0], ArrowUp: [0, 80], ArrowDown: [0, -80] }[e.key];
    if (step) { x += step[0]; y += step[1]; draw(); e.preventDefault(); }
    else if ('+=-0np'.includes(e.key)) act[e.key === '=' ? '+' : e.key](); });
}
