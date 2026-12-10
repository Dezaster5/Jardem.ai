param([switch]$Build)
$ErrorActionPreference = 'Stop'
$projectRoot = $PSScriptRoot
Set-Location -LiteralPath $projectRoot

function Assert-Success([string]$step) {
    if ($LASTEXITCODE -ne 0) { throw "$step failed (exit $LASTEXITCODE)." }
}

docker info --format '{{.ServerVersion}}' *> $null
if ($LASTEXITCODE -ne 0) {
    docker desktop start
    Assert-Success 'Docker Desktop startup'
    $dockerReady = $false
    for ($attempt = 0; $attempt -lt 30; $attempt++) {
        docker info --format '{{.ServerVersion}}' *> $null
        if ($LASTEXITCODE -eq 0) { $dockerReady = $true; break }
        Start-Sleep -Seconds 2
    }
    if (-not $dockerReady) { throw 'Docker Engine did not become ready. Open Docker Desktop and retry.' }
}

if ($Build) {
    $bundledNodeDir = Join-Path $env:USERPROFILE '.cache/codex-runtimes/codex-primary-runtime/dependencies/node/bin'
    if (Test-Path -LiteralPath (Join-Path $bundledNodeDir 'node.exe')) { $env:Path = "$bundledNodeDir;$env:Path" }
    $nodeVersion = node -p 'process.versions.node'
    if ([version]$nodeVersion -lt [version]'24.15.0') { throw 'Use Node.js 24.15 or newer to rebuild the checked-in dependency set.' }
    Push-Location -LiteralPath (Join-Path $projectRoot 'web')
    try {
        npm.cmd ci --no-audit --no-fund
        Assert-Success 'Web dependency installation'
        npm.cmd run build
        Assert-Success 'Web build'
    } finally { Pop-Location }
    foreach ($appName in @('citizen','responder')) {
        Push-Location -LiteralPath (Join-Path $projectRoot "mobile/$appName")
        try {
            flutter build web --release --base-href "/app/$appName/" --no-web-resources-cdn --no-wasm-dry-run
            Assert-Success "$appName build"
        } finally { Pop-Location }
    }
}

foreach ($artifact in @('web/dist/index.html','mobile/citizen/build/web/main.dart.js','mobile/responder/build/web/main.dart.js')) {
    if (-not (Test-Path -LiteralPath (Join-Path $projectRoot $artifact))) { throw "Missing $artifact. Run this script with -Build first." }
}
if ($Build) { docker compose up -d --build } else { docker compose up -d }
Assert-Success 'Platform startup'
$ready = $false
for ($attempt = 0; $attempt -lt 20; $attempt++) {
    try {
        $health = Invoke-RestMethod -Uri 'http://localhost:8080/api/v1/health' -TimeoutSec 3
        $ready = $true
        break
    } catch { Start-Sleep -Seconds 2 }
}
if (-not $ready) { throw 'API is not ready. Inspect docker compose logs backend.' }
Write-Host 'Website:   http://localhost:8080/'
Write-Host 'Citizen:   http://localhost:8080/app/citizen/'
Write-Host 'Responder: http://localhost:8080/app/responder/ (smp7 / 1234)'
Write-Host 'API docs:  http://localhost:8080/api/docs'
