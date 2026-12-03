<#
  Starts a Wire Runner test run on GitHub Actions (Android only).
    powershell -ExecutionPolicy Bypass -File .\run-wire-runner.ps1                 # anna + malik
    powershell -ExecutionPolicy Bypass -File .\run-wire-runner.ps1 -Personas grace,layla
  Personas with Android devices: anna malik layla kenji grace lucia ravi olga felipe mehmet (see personas.json).

  The APK lives here ENCRYPTED (apps/wire-runner/app.apk.enc) because this repo is public.
  Its key is the BUILD_ARGS secret; the "android_build" step below decrypts it on the runner.
  To ship a new build: see apps/wire-runner/README.md.
#>
param([string]$Personas = "anna,malik", [string]$Model = "sonnet")

$gh = (Get-Command gh -ErrorAction SilentlyContinue).Source
if (-not $gh) { $gh = "$env:ProgramFiles\GitHub CLI\gh.exe" }

& $gh workflow run agent-testers.yml `
  -f app_dir=apps/wire-runner `
  -f app_id=com.wirerunner.game `
  -f framework=capacitor `
  -f android_build="openssl enc -d -aes-256-cbc -pbkdf2 -in app.apk.enc -out app.apk -pass env:BUILD_ARGS_SECRET" `
  -f apk_path=app.apk `
  -f android_personas=$Personas `
  -f ios_personas=none `
  -f brief=briefs/wire-runner.md `
  -f model=$Model
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Start-Sleep -Seconds 5
$id = & $gh run list --workflow agent-testers.yml --limit 1 --json databaseId -q ".[0].databaseId"
Write-Host "Started run $id. Follow it with:  gh run watch $id"
Write-Host "When it finishes, decrypt the reports with (Git Bash):  bash scripts/collect.sh $id"
