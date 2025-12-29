Write-Host "== Lista Certa bootstrap =="

flutter doctor
if ($LASTEXITCODE -ne 0) { exit 1 }

flutter pub get
if ($LASTEXITCODE -ne 0) { exit 1 }

Write-Host ""
Write-Host "OK. Agora:"
Write-Host "1) Configure Firebase: docs/SETUP_FIREBASE.md"
Write-Host "2) Rode: flutter run"


