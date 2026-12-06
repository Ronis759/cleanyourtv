# Пакетный запуск CleanYourTV на трёх Android TV-приставках в одной сети.
# Windows PowerShell. Запуск из любого места:
#   powershell -ExecutionPolicy Bypass -File E:\OpenCode\cleanyourtv\apply-all.ps1
#
# Скрипт НЕ вносит изменений без подтверждения: на каждом шаге спрашивает y/N.
# IP-адреса НЕ хранятся в файле (правило репозитория): введите их при запуске
# или передайте параметром -Devices.
#
# Пример с явными адресами:
#   .\apply-all.ps1 -Devices @(
#     @{Name='Xiaomi (зал)';    Ip='192.168.0.105'; List='examples\xiaomi-tv-box-s-2nd-gen\debloat.txt'},
#     @{Name='Tanix (кухня)';   Ip='192.168.0.130'; List='examples\tanix-tx5\debloat.txt'},
#     @{Name='Tanix (спальня)'; Ip='192.168.0.143'; List='examples\tanix-tx5\debloat.txt'}
#   ) -InstallLauncher

param(
    [array]$Devices = @(),
    [switch]$InstallLauncher,
    [switch]$SkipDebloat,
    [switch]$SkipProbe
)

$ErrorActionPreference = 'Stop'
$OutputEncoding = New-Object System.Text.UTF8Encoding $false
$repo = $PSScriptRoot

function Read-Ip([string]$label) {
    $ip = Read-Host "$label — введите IP-адрес приставки"
    if ($ip -notmatch '^\d{1,3}(\.\d{1,3}){3}$') { throw "Непохожий IP-адрес: $ip" }
    return $ip
}

function Confirm([string]$question) {
    $answer = Read-Host "$question [y/N]"
    return ($answer -match '^(y|д|yes|да)$')
}

function Invoke-Step([string]$description, [scriptblock]$body) {
    Write-Host "`n=== $description ===" -ForegroundColor Cyan
    try { & $body }
    catch { Write-Warning "Ошибка на шаге «$description»: $_" }
}

# 1. Собираем список приставок.
if ($Devices.Count -eq 0) {
    Write-Host 'IP-адреса не переданы — спрашиваю по очереди.' -ForegroundColor Yellow
    $Devices = @(
        @{ Name = 'Xiaomi TV Box S (2nd Gen), зал'; Ip = (Read-Ip 'Зал');    List = 'examples\xiaomi-tv-box-s-2nd-gen\debloat.txt' },
        @{ Name = 'Tanix TX5, кухня';               Ip = (Read-Ip 'Кухня');  List = 'examples\tanix-tx5\debloat.txt' },
        @{ Name = 'Tanix TX5, спальня';             Ip = (Read-Ip 'Спальня');List = 'examples\tanix-tx5\debloat.txt' }
    )
}

Write-Host "`nБудут обработаны приставки:" -ForegroundColor Green
foreach ($d in $Devices) { Write-Host (" - {0}: {1} -> {2}" -f $d.Name, $d.Ip, $d.List) }
if (-not (Confirm 'Продолжить?')) { Write-Host 'Отменено пользователем.'; exit }

$py = Join-Path $repo 'tools\venv\Scripts\python.exe'
if (-not (Test-Path -LiteralPath $py)) {
    throw 'Нет tools\venv. Сначала: python -m venv tools\venv; tools\venv\Scripts\python.exe -m pip install -r tools\requirements.txt'
}

foreach ($d in $Devices) {
    $ip = [string]$d.Ip
    Write-Host "`n##############################" -ForegroundColor Yellow
    Write-Host "ПРИСТАВКА: $($d.Name) ($ip)" -ForegroundColor Yellow
    Write-Host '##############################' -ForegroundColor Yellow

    if (-not $SkipProbe) {
        Invoke-Step "Разведка ($ip): модель, версия Android, прошивка" {
            & $py -I (Join-Path $repo 'tools\tv.py') --probe
        }
        Invoke-Step "Список пакетов ($ip) — сохраняю в backup\" {
            $dir = Join-Path $repo 'backup'
            New-Item -ItemType Directory -Force -Path $dir | Out-Null
            $out = Join-Path $dir (($ip -replace '\.', '_') + '-packages.txt')
            (& $py -I (Join-Path $repo 'tools\tv.py') 'pm list packages') | Set-Content -LiteralPath $out -Encoding UTF8
            Write-Host "Сохранено: $out"
        }
    }

    if (-not $SkipDebloat) {
        if (Confirm "Применить debloat-лист к $($d.Name)? (пакеты только ОТКЛЮЧАЮТСЯ, не удаляются)") {
            Invoke-Step "Отключение пакетов ($ip)" {
                & (Join-Path $repo 'tools\disable.ps1') -List (Join-Path $repo $d.List) -TvHost $ip
            }
        } else { Write-Host 'Debloat пропущен.' -ForegroundColor DarkYellow }
    }

    if ($InstallLauncher) {
        if (Confirm "Собрать и установить одинаковый лаунчер на $($d.Name)?") {
            Invoke-Step "Установка лаунчера ($ip)" {
                & (Join-Path $repo 'launcher\build-and-install.ps1') -TvHost $ip
            }
        } else { Write-Host 'Лаунчер пропущен.' -ForegroundColor DarkYellow }
    }

    Write-Host "`nЗавершено для $($d.Name). Не забудьте выключить отладку ADB на приставке." -ForegroundColor Green
}

Write-Host "`nВсе приставки обработаны. Проверьте главные экраны пультом." -ForegroundColor Green
