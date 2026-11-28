$ErrorActionPreference = 'Stop'
$root = (Get-Location).Path
$yaml = Join-Path $root '_quarto.yml'
$index = Join-Path $root 'index.qmd'
if (!(Test-Path $yaml) -or !(Test-Path $index) -or !(Test-Path (Join-Path $root 'chapters/ch16.qmd'))) { throw 'Run this script from the full Quarto book folder.' }
$y = [IO.File]::ReadAllText($yaml)
$i = [IO.File]::ReadAllText($index)
if ($y -notmatch 'Introduction to Quarto') { throw 'Unexpected project title.' }
if ($i -notmatch '(?m)^# Preface') { throw 'Preface heading not found.' }
$backup = Join-Path $env:TEMP ('quarto-cover-backup-' + [guid]::NewGuid())
New-Item -ItemType Directory $backup | Out-Null
Copy-Item $yaml,$index $backup
$utf8 = New-Object System.Text.UTF8Encoding($false)
$y = $y.Replace('Abraham Ayebo, PhD','Abraham Ayebo').Replace('Abraham Ayebo, (PhD)','Abraham Ayebo')
$cover = @'
::: {.content-visible when-format="html"}

```{=html}
<section aria-label="Book cover" style="background:linear-gradient(145deg,#14364b,#102738);color:#fff;padding:clamp(24px,5vw,54px);border-radius:8px;margin:1.5rem 0 2rem;overflow:hidden">
<p style="color:#eac17a;letter-spacing:.13em;text-transform:uppercase;font-size:.8rem;font-weight:600">Computational research &amp; publishing</p>
<div style="font-size:clamp(2rem,5vw,3.6rem);font-weight:700;line-height:1.12;margin:1rem 0">Introduction to Quarto</div>
<p style="font-size:1.2rem;line-height:1.5;color:#e0edf0">A Practical Guide to Reproducible Research, Teaching, and Scientific Publishing Using R and Python</p>
<svg viewBox="0 0 640 260" role="img" aria-label="R and Python code and data converge into a reproducible Quarto document, then branch into web, PDF and slides" style="width:100%;height:auto;margin:1rem 0" xmlns="http://www.w3.org/2000/svg">
<defs><pattern id="qc-grid" width="24" height="24" patternUnits="userSpaceOnUse"><path d="M24 0H0V24" fill="none" stroke="#fff" stroke-opacity=".09"/></pattern><marker id="qc-arrow" markerWidth="8" markerHeight="8" refX="7" refY="4" orient="auto"><path d="M0 0L8 4L0 8Z" fill="#eac17a"/></marker></defs>
<rect width="640" height="260" fill="url(#qc-grid)"/>
<g fill="none" stroke="#eac17a" stroke-width="2" marker-end="url(#qc-arrow)"><path d="M145 55H190Q205 55 205 75V105H248"/><path d="M145 130H248"/><path d="M145 205H190Q205 205 205 185V155H248"/><path d="M392 105H435V55H490"/><path d="M392 130H490"/><path d="M392 155H435V205H490"/></g>
<g fill="#164d5b" stroke="#79c9c7" stroke-width="1.5"><rect x="15" y="28" width="130" height="54" rx="7"/><rect x="15" y="103" width="130" height="54" rx="7"/><rect x="15" y="178" width="130" height="54" rx="7"/><rect x="490" y="28" width="135" height="54" rx="7"/><rect x="490" y="103" width="135" height="54" rx="7"/><rect x="490" y="178" width="135" height="54" rx="7"/></g>
<g fill="#fff" font-family="system-ui,sans-serif" font-size="17" text-anchor="middle"><text x="80" y="61">R code</text><text x="80" y="136">Python code</text><text x="80" y="211">Data</text><text x="557" y="61">Web</text><text x="557" y="136">PDF</text><text x="557" y="211">Slides</text></g>
<rect x="250" y="48" width="140" height="164" rx="9" fill="#f2f6f6" stroke="#eac17a" stroke-width="3"/><text x="320" y="83" fill="#14364b" font-size="21" font-weight="700" text-anchor="middle" font-family="system-ui">Quarto</text><g stroke="#72909b" stroke-width="3" stroke-linecap="round"><path d="M270 100H368M270 110H345M270 120H360"/></g><path d="M270 180V138M270 180H370" stroke="#14364b" fill="none"/><path d="M274 171L295 159L315 165L338 143L365 134" stroke="#087d80" stroke-width="3" fill="none"/><g fill="#c89b4d"><circle cx="295" cy="159" r="4"/><circle cx="338" cy="143" r="4"/><circle cx="365" cy="134" r="4"/></g><text x="320" y="199" font-size="11" fill="#14364b" text-anchor="middle" font-family="system-ui">.qmd</text>
</svg>
<p style="font-size:1.35rem;font-weight:600;margin:1rem 0 0;color:#fff">Abraham Ayebo</p>
</section>
```

:::

'@
if (!$i.Contains('aria-label="Book cover"')) { $i = $i -replace '(?m)^(# Preface[^\r\n]*\r?\n)', ('$1' + "`n" + $cover + "`n") }
[IO.File]::WriteAllText($yaml,$y,$utf8)
[IO.File]::WriteAllText($index,$i,$utf8)
Write-Host "Cover and author updated. Backup: $backup"
