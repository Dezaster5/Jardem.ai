$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
docker compose stop
if ($LASTEXITCODE -ne 0) { throw 'Unable to stop the project containers.' }
Write-Host 'Jardem.ai stopped. Database data has been preserved.'
