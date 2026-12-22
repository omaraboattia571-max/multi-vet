$ErrorActionPreference = 'Stop'
$p = 'D:\disk c\Documents\Default Project\mult-vet\product.html'
$h = Get-Content $p -Raw -Encoding UTF8
$old = [regex]::Match($h, '(?s)<footer>.*?</footer>').Value
$new = @'
  <footer>
    <div class="container foot">
      <img src="logo.png" alt="Multi Vet">
      <div>© Multi Vet — جميع الحقوق محفوظة</div>
      <div style="display:flex;flex-direction:column;align-items:flex-start;gap:10px">
        <div style="display:flex;gap:12px;align-items:center">
          <a href="https://wa.me/201004898046" target="_blank" rel="noopener" aria-label="واتساب" style="width:46px;height:46px;border-radius:14px;display:grid;place-items:center;border:1px solid rgba(255,255,255,.12);background:rgba(255,255,255,.04);color:#5fd6a4">
            <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor" aria-hidden="true"><path d="M20.52 3.48A11.94 11.94 0 0 0 12.02 0C5.4 0 .02 5.37.02 11.98c0 2.11.55 4.17 1.6 5.99L0 24l6.2-1.6a11.96 11.96 0 0 0 5.82 1.48h.01c6.61 0 11.99-5.38 11.99-11.99 0-3.2-1.25-6.21-3.5-8.41ZM12.03 21.86h-.01a9.9 9.9 0 0 1-5.04-1.38l-.36-.21-3.68.95.98-3.58-.24-.37a9.86 9.86 0 0 1-1.52-5.29c0-5.46 4.45-9.91 9.92-9.91 2.65 0 5.14 1.03 7.01 2.9a9.84 9.84 0 0 1 2.9 7.02c0 5.46-4.45 9.87-9.96 9.87Zm5.44-7.4c-.3-.15-1.77-.87-2.05-.97-.27-.1-.47-.15-.67.15-.2.3-.77.97-.95 1.17-.17.2-.35.22-.65.07-.3-.15-1.26-.46-2.4-1.48-.89-.79-1.49-1.77-1.66-2.07-.17-.3-.02-.46.13-.61.13-.13.3-.35.45-.52.15-.17.2-.3.3-.5.1-.2.05-.37-.02-.52-.08-.15-.67-1.62-.92-2.22-.24-.58-.49-.5-.67-.51h-.57c-.2 0-.52.07-.79.37-.27.3-1.04 1.02-1.04 2.49 0 1.47 1.07 2.89 1.22 3.09.15.2 2.1 3.2 5.08 4.49.71.31 1.27.49 1.7.63.71.23 1.36.2 1.87.12.57-.09 1.77-.72 2.02-1.42.25-.7.25-1.3.17-1.42-.07-.12-.27-.2-.57-.35Z"/></svg>
          </a>
          <a href="https://www.facebook.com/share/18mB4w6Zy3/" target="_blank" rel="noopener" aria-label="فيسبوك" style="width:46px;height:46px;border-radius:14px;display:grid;place-items:center;border:1px solid rgba(255,255,255,.12);background:rgba(255,255,255,.04);color:#8ab4ff">
            <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor" aria-hidden="true"><path d="M22 12a10 10 0 1 0-11.56 9.88v-6.99H7.9V12h2.54V9.8c0-2.5 1.49-3.89 3.77-3.89 1.09 0 2.24.2 2.24.2v2.46H15.2c-1.24 0-1.63.77-1.63 1.56V12h2.78l-.44 2.89h-2.34v6.99A10 10 0 0 0 22 12Z"/></svg>
          </a>
          <button id="locationBtn" type="button" aria-label="صور مقر الشركة" title="صور مقر الشركة" style="width:46px;height:46px;border-radius:14px;display:grid;place-items:center;border:1px solid rgba(255,255,255,.12);background:rgba(255,255,255,.04);color:#f2c46d;cursor:pointer">
            <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor" aria-hidden="true"><path d="M12 2a7 7 0 0 0-7 7c0 5.25 7 13 7 13s7-7.75 7-13a7 7 0 0 0-7-7Zm0 9.5A2.5 2.5 0 1 1 12 6.5a2.5 2.5 0 0 1 0 5Z"/></svg>
          </button>
        </div>
        <div style="display:flex;gap:10px;flex-wrap:wrap;align-items:center" aria-label="طرق الدفع">
          <span style="padding:8px 12px;border-radius:10px;border:1px solid rgba(255,255,255,.12);background:rgba(255,255,255,.04);color:#9ec5ff;font-size:12px;font-weight:800;letter-spacing:.3px">VISA</span>
          <span style="padding:8px 12px;border-radius:10px;border:1px solid rgba(255,255,255,.12);background:rgba(255,255,255,.04);color:#c9a7ff;font-size:12px;font-weight:800;letter-spacing:.3px">InstaPay</span>
          <span style="padding:8px 12px;border-radius:10px;border:1px solid rgba(255,255,255,.12);background:rgba(255,255,255,.04);color:#ff8f8f;font-size:12px;font-weight:800;letter-spacing:.3px">Vodafone Cash</span>
        </div>
      </div>
    </div>
  </footer>
'@
if($old){ $h = $h.Replace($old,$new); Set-Content $p -Value $h -Encoding UTF8; 'ok' } else { 'not found' }