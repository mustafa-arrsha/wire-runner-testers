# Wire Runner build under test

`app.apk.enc` is the Wire Runner debug APK (package `com.wirerunner.game`), encrypted with
AES-256 (OpenSSL `enc -aes-256-cbc -pbkdf2`) because this repository is public. The key is stored
only in this repository's `BUILD_ARGS` Actions secret, and the workflow decrypts the APK on the
runner (see `run-wire-runner.ps1`).

## Updating the build

1. In the game repo: `npm run apk` → `dist/WireRunner-debug.apk`
2. Encrypt it with the same key. You don't have to keep the key: just make a new one and replace
   the secret too.
   ```powershell
   $b = New-Object byte[] 32; [Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($b)
   $env:WR_APK_KEY = ($b | % { $_.ToString('x2') }) -join ''
   gh secret set BUILD_ARGS --body $env:WR_APK_KEY
   & "$env:ProgramFiles\Git\usr\bin\openssl.exe" enc -aes-256-cbc -pbkdf2 -salt -in ..\wire-runner\dist\WireRunner-debug.apk -out apps\wire-runner\app.apk.enc -pass env:WR_APK_KEY
   $env:WR_APK_KEY = $null
   ```
3. Commit and push `apps/wire-runner/app.apk.enc`.
