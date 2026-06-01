# ============================================================
#  export-png.ps1
#  แปลงไฟล์ visual-*.html ทั้งหมด -> PNG ความละเอียดสูง (2x)
#  ใช้ Chrome headless (ไม่ต้องลง puppeteer)
#  รัน:  powershell -ExecutionPolicy Bypass -File tools\export-png.ps1
# ============================================================

$ErrorActionPreference = 'Stop'

# --- หา Chrome ---
$chrome = @(
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
  "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $chrome) { Write-Error "ไม่พบ Chrome — ติดตั้ง Chrome ก่อน หรือแก้ path ในสคริปต์"; exit 1 }
Write-Host "ใช้ Chrome: $chrome" -ForegroundColor Cyan

# --- เตรียมโฟลเดอร์ ---
$root   = Split-Path $PSScriptRoot -Parent      # D:\main-repo
$outDir = Join-Path $root 'visual-png'
if (-not (Test-Path $outDir)) { New-Item -ItemType Directory -Path $outDir | Out-Null }

# --- หาไฟล์ visual-*.html ---
$files = Get-ChildItem -Path $root -Filter 'visual-*.html' | Sort-Object Name
if (-not $files) { Write-Error "ไม่พบไฟล์ visual-*.html ใน $root"; exit 1 }

Write-Host "พบ $($files.Count) ไฟล์`n" -ForegroundColor Cyan

foreach ($f in $files) {
  $out = Join-Path $outDir ($f.BaseName + '.png')
  Write-Host "→ $($f.Name)  ..." -NoNewline

  # window-size สูงพอครอบ card; --headless=new จับ full-page ตามเนื้อหา
  $args = @(
    '--headless=new',
    '--disable-gpu',
    '--hide-scrollbars',
    '--force-device-scale-factor=2',
    '--default-background-color=00000000',
    "--screenshot=$out",
    '--window-size=1180,2200',
    ('"file:///' + ($f.FullName -replace '\\','/') + '"')
  )
  & $chrome @args 2>$null | Out-Null

  if (Test-Path $out) {
    $kb = [math]::Round((Get-Item $out).Length / 1KB)
    Write-Host " OK  ($kb KB)" -ForegroundColor Green
  } else {
    Write-Host " FAILED" -ForegroundColor Red
  }
}

Write-Host "`nเสร็จ! ภาพอยู่ใน: $outDir" -ForegroundColor Cyan
