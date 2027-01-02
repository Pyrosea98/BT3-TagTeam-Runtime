# HD texture updater for the game folder (installed as upscaler\actualizar_hd.ps1).
# The game starts it, with no window and at low priority, every time it closes; "Actualizar texturas HD.bat" starts it
# by hand. It does two things, only when there is something to do:
#   1. the fighters' textures saved while playing (textures_dump\pending, the "Automatic HD" setting) are upscaled 4x
#      into textures\AutoHD;
#   2. the game files that are new or changed since its last run (a new character, a mod update) are scanned with
#      texscan.exe: every texture no installed pack has is upscaled 4x into textures\RosterHD
#      (named the way gs_texpack.c looks them up: see scripts/roster_hd/texscan.c).
# -Init only records the game files as they are now (nothing is scanned).
param([switch]$Init)
$ErrorActionPreference = 'Stop'
$game = Split-Path -Parent $PSScriptRoot
Set-Location -LiteralPath $game
$dump = Join-Path $game 'textures_dump'
New-Item -ItemType Directory -Force $dump | Out-Null
$log = Join-Path $dump 'hd_update.log'
function Write-Log($m) { Add-Content -LiteralPath $log -Value ("{0:yyyy-MM-dd HH:mm:ss} {1}" -f (Get-Date), $m) }
$lock = Join-Path $dump 'hd_update.lock'
if ((Test-Path $lock) -and (Get-Item $lock).LastWriteTime -gt (Get-Date).AddHours(-6)) { exit 0 } # one at a time
Set-Content -LiteralPath $lock -Value $PID
$esrgan = Join-Path $PSScriptRoot 'realesrgan-ncnn-vulkan.exe'
$models = Join-Path $PSScriptRoot 'models'
function Invoke-Upscale($from, $to) {
    New-Item -ItemType Directory -Force $to | Out-Null
    $a = "-i `"$from`" -o `"$to`" -n realesrgan-x4plus-anime -s 4 -f png -m `"$models`""
    $p = Start-Process -FilePath $esrgan -ArgumentList $a -WindowStyle Hidden -PassThru
    try { $p.PriorityClass = 'BelowNormal' } catch {}
    $p.WaitForExit()
    return $p.ExitCode
}
try {
    if (-not $Init -and (Test-Path $esrgan)) {
        # 1. textures saved while playing
        $pending = Join-Path $dump 'pending'; $work = Join-Path $dump 'work'; $auto = Join-Path $game 'textures\AutoHD'
        New-Item -ItemType Directory -Force $work | Out-Null
        if (Test-Path $pending) { Get-ChildItem -LiteralPath $pending -Filter *.png | Move-Item -Destination $work -Force }
        $n = @(Get-ChildItem -LiteralPath $work -Filter *.png).Count
        if ($n -gt 0) {
            Write-Log "AutoHD: $n textures saved while playing"
            if ((Invoke-Upscale $work $auto) -eq 0) {
                Get-ChildItem -LiteralPath $work -Filter *.png | Where-Object { Test-Path (Join-Path $auto $_.Name) } | Remove-Item
            }
        }
    }
    # 2. game files new or changed since the last run
    $stampFile = Join-Path $dump 'roster_stamp.txt'
    $old = @{}
    if (Test-Path $stampFile) {
        foreach ($l in [IO.File]::ReadAllLines($stampFile)) { $i = $l.IndexOf('|', $l.IndexOf('|') + 1); if ($i -gt 0) { $old[$l.Substring($i + 1)] = $l.Substring(0, $i) } }
    }
    $files = Get-ChildItem -LiteralPath (Join-Path $game 'data\gamedata') -Recurse -File -Filter *.bin |
        Where-Object { $_.FullName -notmatch '\\pzs3us' }
    $stamp = New-Object System.Collections.Generic.List[string]
    $changed = New-Object System.Collections.Generic.List[string]
    foreach ($f in $files) {
        $k = "$($f.Length)|$($f.LastWriteTimeUtc.Ticks)"
        $stamp.Add("$k|$($f.FullName)")
        if ($old[$f.FullName] -ne $k) { $changed.Add($f.FullName) }
    }
    if (-not $Init -and $changed.Count -gt 0 -and (Test-Path $esrgan)) {
        Write-Log "RosterHD: $($changed.Count) new or changed game files"
        $known = Join-Path $dump 'known.txt'
        Get-ChildItem -LiteralPath (Join-Path $game 'textures') -Recurse -File |
            Where-Object { $_.Extension -match '^\.(png|dds)$' } | ForEach-Object { $_.BaseName.ToLower() } |
            Set-Content -LiteralPath $known -Encoding Ascii
        $list = Join-Path $dump 'roster_list.txt'
        [IO.File]::WriteAllLines($list, $changed)
        $new = Join-Path $dump 'roster_new'
        New-Item -ItemType Directory -Force $new | Out-Null
        $scan = Start-Process -FilePath (Join-Path $PSScriptRoot 'texscan.exe') -ArgumentList "-k `"$known`" -o `"$new`" -l `"$list`"" `
            -WindowStyle Hidden -PassThru -RedirectStandardOutput (Join-Path $dump 'roster_scan.txt')
        try { $scan.PriorityClass = 'BelowNormal' } catch {}
        $scan.WaitForExit()
        $n = @(Get-ChildItem -LiteralPath $new -Filter *.png).Count
        Write-Log "RosterHD: $n new textures to upscale"
        if ($n -gt 0) {
            if ((Invoke-Upscale $new (Join-Path $game 'textures\RosterHD')) -ne 0) { Write-Log 'RosterHD: the upscaler failed'; exit 1 }
            Get-ChildItem -LiteralPath $new -Filter *.png | Remove-Item
        }
    }
    [IO.File]::WriteAllLines($stampFile, $stamp)
    if ($Init) { Write-Log "recorded $($stamp.Count) game files" }
} catch {
    Write-Log "error: $_"
} finally {
    Remove-Item -LiteralPath $lock -ErrorAction SilentlyContinue
}
