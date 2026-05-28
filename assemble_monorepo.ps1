<#
Simple PowerShell helper to move existing folders into a monorepo layout.
Usage: run from workspace root: `.uild_monorepo.ps1`
#>

if (-not (Test-Path "CATalyst-backend")) {
    Write-Host "CATalyst-backend not found; ensure the workspace contains the two project folders." -ForegroundColor Yellow
    exit 1
}
if (-not (Test-Path "CATalyst-frontend")) {
    Write-Host "CATalyst-frontend not found; ensure the workspace contains the two project folders." -ForegroundColor Yellow
    exit 1
}

if (Test-Path backend -or Test-Path frontend) {
    Write-Host "backend or frontend already exists — aborting to avoid overwrite." -ForegroundColor Red
    exit 1
}

Move-Item -Path CATalyst-backend -Destination backend
Move-Item -Path CATalyst-frontend -Destination frontend

Write-Host "Monorepo assembled: ./backend and ./frontend" -ForegroundColor Green
