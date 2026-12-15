# Requer PowerShell executado como Administrador para limpar C:\Windows\Temp

Write-Host "Iniciando limpeza do Windows 11..." -ForegroundColor Cyan

# 1. Esvaziar a Lixeira
try {
    Clear-RecycleBin -Force -ErrorAction Stop
    Write-Host "[OK] Lixeira esvaziada." -ForegroundColor Green
}
catch {
    Write-Host "[AVISO] Nao foi possivel esvaziar a Lixeira: $($_.Exception.Message)" -ForegroundColor Yellow
}

# 2. Limpar arquivos temporarios do usuario (%TEMP%)
$userTemp = $env:TEMP
if (Test-Path $userTemp) {
    Get-ChildItem -Path $userTemp -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "[OK] Arquivos temporarios do usuario limpos ($userTemp)." -ForegroundColor Green
}

# 3. Limpar arquivos temporarios do Windows (C:\Windows\Temp)
$winTemp = "$env:SystemRoot\Temp"
if (Test-Path $winTemp) {
    Get-ChildItem -Path $winTemp -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "[OK] Arquivos temporarios do sistema limpos ($winTemp)." -ForegroundColor Green
}

Write-Host "Limpeza concluida." -ForegroundColor Cyan