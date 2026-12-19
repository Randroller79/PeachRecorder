<# :
@echo off
setlocal
title Budowanie pliku EXE (PS2EXE)
set "BUILD_FILE=%~f0"
set "BUILD_DIR=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ([IO.File]::ReadAllText($env:BUILD_FILE))"
echo.
pause
exit /b
#>

# Peach Recorder build script. Copyright (C) 2026 Randroller79. License: GPL-3.0-or-later (see LICENSE).

# =====================================================================
#  Uniwersalny skrypt budujacy plik EXE (PS2EXE)
#  Polozyc w jednym folderze:
#    - ten plik (dowolna nazwa .bat)
#    - plik programu .bat (w srodku musi byc $global:AppVer i naglowek konczacy sie linia #>)
#    - plik ikony .ico (opcjonalnie; bez niej exe powstanie bez ikony)
#  Skrypt sam: pomija siebie i inne pliki .bat, ktore nie sa programem,
#  wybiera program o najwyzszej wersji (AppVer), bierze nazwe z $global:AppName
#  i buduje <Nazwa>.exe w tym samym folderze.
# =====================================================================

$ErrorActionPreference = 'Stop'
$dir = ([string]$env:BUILD_DIR).TrimEnd('\')
$self = [string]$env:BUILD_FILE
Set-Location -LiteralPath $dir

function Say([string]$t, [string]$c = 'Gray') { Write-Host $t -ForegroundColor $c }

try {
    Say '=== Budowanie pliku .exe ===' 'Cyan'
    Say ('Folder: ' + $dir)

    # 1. Szukanie programu: kazdy .bat poza tym plikiem, w ktorym jest AppVer i naglowek #>
    $found = @()
    $bats = @(Get-ChildItem -LiteralPath $dir -Filter '*.bat' | Where-Object { -not $_.PSIsContainer -and $_.FullName -ne $self })
    foreach ($b in $bats) {
        try {
            $txt = [IO.File]::ReadAllText($b.FullName, [Text.Encoding]::UTF8)
            $m = [regex]::Match($txt, '(?m)^#>\r?$')
            $vm = [regex]::Match($txt, "AppVer\s*=\s*'(\d+(\.\d+)*)'")
            if (-not $m.Success -or -not $vm.Success) { continue }
            $nm = [regex]::Match($txt, "AppName\s*=\s*'([^']+)'")
            $ver = [version]'0.0'
            try { $ver = [version]$vm.Groups[1].Value } catch { }
            $found += [pscustomobject]@{
                File = $b; Text = $txt; HdrEnd = ($m.Index + $m.Length)
                VerText = $vm.Groups[1].Value; Ver = $ver
                Name = $(if ($nm.Success) { $nm.Groups[1].Value } else { [IO.Path]::GetFileNameWithoutExtension($b.Name) })
            }
        } catch { }
    }
    if ($found.Count -eq 0) { throw 'Nie znaleziono w tym folderze pliku programu .bat (z AppVer i naglowkiem #>).' }
    $src = $found | Sort-Object -Descending -Property @{ Expression = { $_.Ver } }, @{ Expression = { $_.File.LastWriteTime } } | Select-Object -First 1
    Say ('Zrodlo:  ' + $src.File.Name + '  (wersja ' + $src.VerText + ')')
    if ($found.Count -gt 1) { Say ('Pominieto starsze pliki: ' + ((@($found | Where-Object { $_ -ne $src } | ForEach-Object { $_.File.Name })) -join ', ')) }

    $code = $src.Text.Substring($src.HdrEnd)
    $parts = @($src.VerText.Split('.'))
    while ($parts.Count -lt 4) { $parts += '0' }
    $ver = ($parts[0..3] -join '.')

    # Nazwa programu i pliku exe (z $global:AppName, bez znakow niedozwolonych w nazwie pliku)
    $appName = [string]$src.Name
    $exeBase = ($appName -replace '[^A-Za-z0-9_\-]', '')
    if (-not $exeBase) { $exeBase = 'Program' }
    Say ('Program: ' + $appName + '  ->  ' + $exeBase + '.exe')

    # 2. Ikona: pierwszy plik .ico w folderze (przy kilku - najnowszy)
    $icoFile = @(Get-ChildItem -LiteralPath $dir -Filter '*.ico' | Where-Object { -not $_.PSIsContainer } | Sort-Object LastWriteTime -Descending) | Select-Object -First 1
    if ($icoFile) { Say ('Ikona:   ' + $icoFile.Name) } else { Say 'UWAGA: brak pliku .ico - exe powstanie bez ikony.' 'Yellow' }

    $tmp = Join-Path $env:TEMP ($exeBase + '_build.ps1')
    [IO.File]::WriteAllText($tmp, $code, (New-Object Text.UTF8Encoding($true)))

    # 3. Modul PS2EXE (instalacja jednorazowa, wymaga internetu)
    if (-not (Get-Module -ListAvailable -Name ps2exe)) {
        Say 'Instaluje modul PS2EXE (jednorazowo, potrzebny internet)...' 'Yellow'
        try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch { }
        try { Install-PackageProvider -Name NuGet -MinimumVersion 2.8.5.201 -Force -Scope CurrentUser | Out-Null } catch { }
        Install-Module -Name ps2exe -Scope CurrentUser -Force -AllowClobber
    }
    Import-Module ps2exe

    # 4. Kompilacja
    $out = Join-Path $dir ($exeBase + '.exe')
    if (Test-Path -LiteralPath $out) { Remove-Item -LiteralPath $out -Force }
    $opt = @{
        inputFile   = $tmp
        outputFile  = $out
        noConsole   = $true
        noOutput    = $true
        noError     = $true
        STA         = $true
        x64         = $true
        supportOS   = $true
        title       = $appName
        product     = $appName
        description = ($appName + ' - live stream recorder')
        version     = $ver
    }
    if ($icoFile) { $opt.iconFile = $icoFile.FullName }
    Say 'Kompiluje...'
    Invoke-ps2exe @opt | Out-Null

    if (-not (Test-Path -LiteralPath $out)) { throw ('Kompilacja nie utworzyla pliku ' + $exeBase + '.exe.') }
    $kb = [math]::Round((Get-Item -LiteralPath $out).Length / 1KB)
    Say ''
    Say ('GOTOWE: ' + $out + '  (' + $kb + ' KB)') 'Green'
    Say ('Obok ' + $exeBase + '.exe musza lezec yt-dlp.exe i ffmpeg.exe (tak jak przy wersji .bat).')
    Say 'Jesli antywirus zablokuje plik: patrz instrukcja (falszywy alarm - dodaj wyjatek).'
} catch {
    Say ''
    Say ('BLAD: ' + $_.Exception.Message) 'Red'
    Say 'Zrob zrzut ekranu tego okna i wyslij do Claude.' 'Yellow'
} finally {
    try { if ($tmp -and (Test-Path -LiteralPath $tmp)) { Remove-Item -LiteralPath $tmp -Force } } catch { }
}
