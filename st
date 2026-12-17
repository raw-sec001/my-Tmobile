/* ============================================================
   THEME — change colors and backgrounds here.
   ============================================================ */
:root {
  --page-bg-image: none;
  --modal-bg-image: none;
  --page-overlay-color: rgba(8, 18, 38, .48);
  --modal-overlay-color: rgba(8, 18, 38, .58);
  --page-bg-color: #101a30;
  --gate-bg-color: rgba(8, 18, 38, .74);

  --hero-color-1: #d81b8c;
  --hero-color-2: #a316c9;
  --hero-color-3: #7d1fd1;
  --hero-text-color: #ffffff;
  --hero-text-muted: rgba(255, 255, 255, .82);

  --primary: #6757e8;
  --primary-hover: #5142cf;
  --accent: #16a6a0;

  --surface: rgba(255, 255, 255, .96);
  --surface-soft: #f3f6fc;
  --surface-card: #ffffff;
  --input-bg: #ffffff;
  --input-bg-readonly: var(--surface-soft);

  --text: #18233a;
  --text-muted: #68748a;
  --text-on-primary: #ffffff;

  --border: #dce3ef;
  --radius: 20px;
  --shadow: 0 24px 70px rgba(0, 0, 0, .24);
}

* { box-sizing: border-box; }

html, body { height: 100%; }

body {
  margin: 0;
  min-height: 100vh;
  min-height: 100dvh;
  padding: 28px 18px;
  padding-left: max(18px, env(safe-area-inset-left));
  padding-right: max(18px, env(safe-area-inset-right));
  padding-bottom: max(18px, env(safe-area-inset-bottom));
  font-family: Inter, ui-sans-serif, system-ui, -apple-system, Segoe UI, sans-serif;
  color: var(--text);
  background-color: var(--page-bg-color);
  background-image: linear-gradient(var(--page-overlay-color), var(--page-overlay-color)), var(--page-bg-image);
  background-position: center;
  background-size: cover;
  background-attachment: fixed;
  -webkit-text-size-adjust: 100%;
}

button, input { font: inherit; }

/* iOS zooms in when focusing inputs with font-size < 16px. Keep inputs ≥ 16px on small screens. */
@media (max-width: 650px) {
  input, button { font-size: 16px; }
}

.shell {
  width: min(980px, 100%);
  margin: 0 auto;
  overflow: hidden;
  border: 1px solid rgba(255,255,255,.35);
  border-radius: 26px;
  background: var(--surface);
  box-shadow: var(--shadow);
}

/* ---------- HERO STRIP ---------- */
.hero {
  position: relative;
  padding: 28px clamp(22px, 5vw, 48px) 34px;
  color: var(--hero-text-color);
  background: linear-gradient(120deg, var(--hero-color-1), var(--hero-color-2) 55%, var(--hero-color-3));
}
.hero-brand {
  display: flex;
  align-items: center;
  gap: 16px;
}
.logo {
  flex: none;
  width: 56px;
  height: 56px;
  display: block;
}
.eyebrow {
  margin: 0 0 6px;
  font-size: .76rem;
  font-weight: 800;
  letter-spacing: .16em;
  text-transform: uppercase;
  opacity: .85;
}
h1 { margin: 0; font-size: clamp(1.8rem, 4vw, 2.7rem); letter-spacing: -.04em; }
.hero p { margin: 14px 0 0; max-width: 620px; line-height: 1.55; color: var(--hero-text-muted); }

main { padding: clamp(20px, 4vw, 38px); }
.section-title { margin: 0 0 14px; font-size: 1.15rem; }
.section-subtitle { margin: 0 0 22px; color: var(--text-muted); font-size: .94rem; }

.form-section {
  margin-bottom: 22px;
  padding: 22px;
  border: 1px solid var(--border);
  border-radius: 18px;
  background: var(--surface-card);
}
.form-section:last-of-type { margin-bottom: 0; }

.grid { display: grid; grid-template-columns: repeat(2, minmax(0,1fr)); gap: 19px; }
.field { min-width: 0; }
.field.full { grid-column: 1 / -1; }
label { display: block; margin-bottom: 8px; font-size: .88rem; font-weight: 750; }
input {
  width: 100%;
  min-height: 49px;
  padding: 12px 14px;
  border: 1px solid var(--border);
  border-radius: 12px;
  outline: none;
  background: var(--input-bg);
  color: var(--text);
  font-size: 16px;
  transition: border-color .18s, box-shadow .18s;
}
input:focus { border-color: var(--primary); box-shadow: 0 0 0 3px rgba(103,87,232,.14); }
input[readonly] { background: var(--input-bg-readonly); color: #48536a; }
.hint { margin: 7px 0 0; color: var(--text-muted); font-size: .78rem; }

.address-grid { display: grid; grid-template-columns: 2fr 1fr; gap: 12px; }
.address-grid .wide { grid-column: 1 / -1; }

.upload-panel {
  margin-top: 0;
  padding: 22px;
  border: 1px dashed #aab6ce;
  border-radius: 18px;
  background: var(--surface-soft);
}
.upload-head { display: flex; align-items: flex-start; justify-content: space-between; gap: 14px; }
.upload-head .section-title { margin: 0 0 5px; }
.upload-head p { margin: 0; color: var(--text-muted); font-size: .87rem; line-height: 1.45; }
.counter {
  flex: none;
  padding: 7px 11px;
  border-radius: 999px;
  color: #3e348f;
  background: #e8e5ff;
  font-size: .78rem;
  font-weight: 800;
}
.dropzone {
  display: grid;
  place-items: center;
  min-height: 145px;
  margin-top: 17px;
  padding: 18px;
  border: 1px solid var(--border);
  border-radius: 14px;
  background: var(--surface-card);
  text-align: center;
}
.upload-icon { display: block; margin-bottom: 8px; font-size: 2rem; }
.dropzone strong { font-size: .95rem; }
.dropzone span { display: block; margin-top: 5px; color: var(--text-muted); font-size: .8rem; }
.choose-btn, .submit-btn, .modal-btn {
  border: 0;
  border-radius: 12px;
  color: var(--text-on-primary);
  background: var(--primary);
  font-weight: 800;
  cursor: pointer;
  transition: background .18s, transform .18s;
  min-height: 48px; /* comfortable tap target */
}
.choose-btn { margin-top: 13px; padding: 11px 17px; font-size: .88rem; }
.choose-btn:hover, .submit-btn:hover, .modal-btn:hover { background: var(--primary-hover); }
button:active { transform: translateY(1px); }
.previews { display: grid; grid-template-columns: repeat(3, minmax(0,1fr)); gap: 12px; margin-top: 14px; }
.preview {
  position: relative;
  overflow: hidden;
  aspect-ratio: 1.35;
  border: 1px solid var(--border);
  border-radius: 12px;
  background: #e7ebf3;
}
.preview img { width: 100%; height: 100%; object-fit: cover; display: block; }
.preview-name {
  position: absolute;
  right: 0; bottom: 0; left: 0;
  overflow: hidden;
  padding: 5px 7px;
  color: white;
  background: rgba(12,20,38,.72);
  font-size: .68rem;
  text-overflow: ellipsis;
  white-space: nowrap;
}
.preview-remove {
  position: absolute;
  top: 6px;
  right: 6px;
  width: 28px;
  height: 28px;
  border: 0;
  border-radius: 999px;
  background: rgba(12,20,38,.72);
  color: #fff;
  font-size: .8rem;
  font-weight: 800;
  line-height: 1;
  cursor: pointer;
  display: grid;
  place-items: center;
}
.preview-remove:hover { background: rgba(12,20,38,.9); }
.actions { display: flex; justify-content: flex-end; margin-top: 25px; }
.submit-btn { min-width: 190px; padding: 15px 22px; font-size: .96rem; }
.status { display: none; margin-top: 17px; padding: 13px 15px; border-radius: 11px; background: #e8f7ef; color: #17633c; font-size: .88rem; line-height: 1.5; }
.status.show { display: block; }
.status.error { background: #fdecec; color: #a22b36; }
.status a { color: var(--primary); font-weight: 700; word-break: break-all; }
.consent-panel {
  display: none;
  margin-top: 20px;
  padding: 20px;
  border: 1px solid #c9d4e7;
  border-radius: 15px;
  background: #f8faff;
}
.consent-panel.show { display: block; }
.consent-panel h3 { margin: 0 0 8px; font-size: 1.05rem; }
.consent-panel p, .consent-panel li { color: #536078; font-size: .86rem; line-height: 1.5; }
.consent-panel ul { margin: 8px 0 14px; padding-left: 20px; }
.consent-check { display: flex; align-items: flex-start; gap: 10px; margin-top: 14px; }
.consent-check input { width: 18px; min-height: 18px; height: 18px; margin: 2px 0 0; flex: none; }
.consent-check label { margin: 0; font-weight: 600; line-height: 1.45; }
.confirm-btn {
  margin-top: 16px; padding: 12px 17px; border: 0; border-radius: 11px;
  color: var(--text-on-primary); background: var(--primary); font-weight: 800; cursor: pointer;
  min-height: 48px;
}
.confirm-btn:disabled { opacity: .45; cursor: not-allowed; }
.footer-note { margin: 20px 0 0; color: var(--text-muted); font-size: .76rem; text-align: center; }

/* ---------- LOGIN GATE ---------- */
.gate {
  position: fixed;
  z-index: 10;
  inset: 0;
  display: grid;
  place-items: center;
  padding: 18px;
  padding-top: max(18px, env(safe-area-inset-top));
  padding-bottom: max(18px, env(safe-area-inset-bottom));
  background-color: var(--gate-bg-color);
  background-image: linear-gradient(var(--modal-overlay-color), var(--modal-overlay-color)), var(--modal-bg-image);
  background-position: center;
  background-size: cover;
  overflow-y: auto;
}
.gate.hidden { display: none; }
.modal {
  width: min(420px, 100%);
  padding: 31px;
  border: 1px solid rgba(255,255,255,.5);
  border-radius: 23px;
  background: rgba(255,255,255,.97);
  box-shadow: 0 28px 90px rgba(0,0,0,.4);
}
.modal-mark {
  display: grid;
  place-items: center;
  width: 52px;
  height: 52px;
  margin-bottom: 18px;
  border-radius: 16px;
  color: var(--text-on-primary);
  background: linear-gradient(135deg, var(--primary), var(--accent));
  font-size: 1.45rem;
}
.modal h2 { margin: 0 0 7px; font-size: 1.55rem; }
.modal-copy { margin: 0 0 22px; color: var(--text-muted); font-size: .9rem; line-height: 1.5; }
.modal .field { margin-top: 15px; }
.modal-btn { width: 100%; margin-top: 22px; padding: 14px; }
.demo-note { margin: 13px 0 0; color: var(--text-muted); font-size: .74rem; line-height: 1.45; text-align: center; }
.modal-error { display: none; margin-top: 12px; color: #a22b36; font-size: .82rem; }
.modal-error.show { display: block; }

/* ---------- "Use this picture?" modal ---------- */
.use-modal-backdrop {
  position: fixed;
  inset: 0;
  z-index: 20;
  display: grid;
  place-items: center;
  padding: 18px;
  padding-top: max(18px, env(safe-area-inset-top));
  padding-bottom: max(18px, env(safe-area-inset-bottom));
  background: rgba(8, 18, 38, .62);
  -webkit-backdrop-filter: blur(3px);
  backdrop-filter: blur(3px);
  overflow-y: auto;
  animation: gateIn .18s ease both;
}
.use-modal-backdrop[hidden] { display: none; }
.use-modal {
  width: min(420px, 100%);
  margin: auto;
  padding: 26px;
  border: 1px solid rgba(255,255,255,.7);
  border-radius: 20px;
  background: #fff;
  box-shadow: 0 26px 70px rgba(0,0,0,.35);
  animation: modalIn .22s cubic-bezier(.2,.7,.3,1) both;
  display: flex;
  flex-direction: column;
  text-align: center;
  max-height: calc(100dvh - 36px);
  overflow-y: auto;
}
.use-modal-badge {
  display: grid;
  place-items: center;
  width: 48px;
  height: 48px;
  margin: 0 auto 14px;
  border-radius: 14px;
  color: #fff;
  background: linear-gradient(135deg, var(--primary), var(--accent));
  font-size: 1.3rem;
  flex: none;
}
.use-modal h3 {
  margin: 0 0 6px;
  font-size: 1.2rem;
  color: var(--text);
}
.use-modal-copy {
  margin: 0 0 14px;
  color: var(--text-muted);
  font-size: .9rem;
  line-height: 1.45;
}
.use-modal-name {
  margin: 0 0 20px;
  padding: 12px 14px;
  border: 1px solid var(--border);
  border-radius: 12px;
  background: var(--surface-soft);
  color: var(--text);
  font-size: .88rem;
  font-weight: 700;
  word-break: break-all;
  text-align: center;
}
.use-modal-actions {
  display: flex;
  gap: 10px;
  justify-content: flex-end;
  flex: none;
  margin-top: auto;
}
.use-modal-btn {
  padding: 12px 18px;
  min-height: 48px;
  border: 0;
  border-radius: 12px;
  font-weight: 800;
  font-size: .9rem;
  cursor: pointer;
  transition: background .18s, transform .18s;
}
.use-modal-btn:active { transform: translateY(1px); }
.use-modal-btn.primary {
  background: var(--primary);
  color: #fff;
}
.use-modal-btn.primary:hover { background: var(--primary-hover); }
.use-modal-btn.secondary {
  background: var(--surface-soft);
  color: var(--text);
  border: 1px solid var(--border);
}
.use-modal-btn.secondary:hover { background: #e7ebf3; }

/* ---------- Animations ---------- */
@keyframes gateIn {
  from { opacity: 0; }
  to   { opacity: 1; }
}
@keyframes modalIn {
  from { opacity: 0; transform: translateY(18px) scale(.98); }
  to   { opacity: 1; transform: translateY(0) scale(1); }
}

/* ---------- Responsive (mobile) ---------- */
@media (max-width: 650px) {
  body { padding: 12px 9px; padding-left: max(9px, env(safe-area-inset-left)); padding-right: max(9px, env(safe-area-inset-right)); }
  .shell { border-radius: 20px; }
  .hero { padding: 22px 20px 26px; }
  .hero-brand { gap: 12px; }
  .logo { width: 46px; height: 46px; }
  main { padding: 18px; }
  .form-section { padding: 18px; border-radius: 16px; }
  .grid { grid-template-columns: 1fr; gap: 16px; }
  .field.full { grid-column: auto; }
  .address-grid { grid-template-columns: 1fr; }
  .address-grid .wide { grid-column: auto; }
  .upload-head { flex-direction: column; align-items: stretch; }
  .upload-panel { padding: 18px; }
  .dropzone { min-height: 130px; padding: 16px; }
  .previews { grid-template-columns: 1fr 1fr; }
  .actions { justify-content: stretch; }
  .submit-btn { width: 100%; min-width: 0; }
  .consent-panel { padding: 16px; }
  .modal { padding: 24px; border-radius: 20px; }
  .use-modal { padding: 22px; border-radius: 18px; }
  .use-modal-actions { flex-direction: column-reverse; }
  .use-modal-btn { width: 100%; }
}

@media (max-width: 380px) {
  .previews { grid-template-columns: 1fr; }
  .hero { padding: 18px 16px 22px; }
  h1 { font-size: 1.6rem; }
}
