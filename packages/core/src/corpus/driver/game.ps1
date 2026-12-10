[CmdletBinding()]
param(
    # Prepare: build the capture host install in -HostDir: a junction copy of the Steam game with
    #   the pinned Anvil and Tongs releases and Bellows, which a capture's game runs with as most
    #   players' games do: -BellowsZip, or without it the newest stable release, which the lab
    #   fetches (zips checked against the SHA256SUMS.txt next to them), Tongs set to input = true
    #   (its game calls stay off by default), and host.json with every hash.
    # Check: the lab's preflight for one start (Process Lasso rule, both eu4.exe hashes, no game
    #   running, the copy's own `anvil` folder (an Anvil in the Steam folder does not reach it),
    #   the junctions, the plugin hashes).
    # Start: Check, then start the copy suspended with CreateProcess, mask 1-7, with
    #   -userdir=<ProfileDir>/ and continue=<Save> when given; prints the verified session record.
    # Stop: close only the process of -Record after its PID, image path and creation time are
    #   verified again, and the games it restarted itself; prints what happened.
    # Cursor: where the real mouse cursor is and the rectangle Windows confines it to, in screen
    #   pixels (read only). The game scrolls the map towards a cursor outside its window, so
    #   captures from a save need it inside.
    # Pin: put the real cursor on -X,-Y and confine it to that one pixel (ClipCursor). The clip
    #   outlives this process; Ctrl+Alt+Del, Win+L and any window coming to the front clear it: the user's way out.
    # Release: confine the cursor no more (ClipCursor(NULL)).
    # While the screen is locked these calls fail (Win32 error 203): the three print
    #   `unavailable` with the failed call instead of the cursor.
    # Lock: the lab's game lock for a whole run. When EU4LAB_GAME_LOCK_TOKEN is the token of the
    #   lock held now (the run was started under a batch's lock), that lock, with inherited = true;
    #   otherwise a new one for -Owner, held by -HolderPid for at most -Minutes. Throws when another
    #   session holds it. Prints the token and when the lock expires.
    # Unlock: release the lock of -Token; prints whether it was still held by that token.
    [Parameter(Mandatory)][ValidateSet('Prepare', 'Check', 'Start', 'Stop', 'Cursor', 'Pin', 'Release', 'Lock', 'Unlock')][string]$Action,
    [Parameter(Mandatory)][string]$Lab,
    [Parameter(Mandatory)][string]$HostDir,
    [string]$AnvilZip,
    [string]$TongsZip,
    [string]$BellowsZip,
    [string]$ProfileDir,
    [ValidatePattern('^[A-Za-z0-9_.-]+\.eu4$')][string]$Save,
    [string]$Record,
    [int]$X,
    [int]$Y,
    [string]$Owner,
    [ValidateRange(1, 240)][int]$Minutes = 240,
    [int]$HolderPid,
    [string]$Token
)
# The capture driver of happy-dwarf-team/etch#42. Every game run follows the EU4 engine lab's
# procedure (its AGENTS.md): hashes and the Process Lasso rule checked before the start, the copy
# started suspended with an explicit mask, closed only after its identity is verified again. The
# original eu4.exe, the player's profile, saves and mods are only read; nothing is installed into
# the Steam folder; Windows display settings are never touched. Output: one JSON object.
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
if ($Action -in 'Cursor', 'Pin', 'Release') {
    Add-Type -Namespace EtchCapture -Name Mouse -MemberDefinition @'
[StructLayout(LayoutKind.Sequential)] public struct POINT { public int X, Y; }
[StructLayout(LayoutKind.Sequential)] public struct RECT { public int Left, Top, Right, Bottom; }
[DllImport("user32.dll")] public static extern IntPtr SetThreadDpiAwarenessContext(IntPtr context);
[DllImport("user32.dll", SetLastError = true)] public static extern bool GetCursorPos(out POINT point);
[DllImport("user32.dll", SetLastError = true)] public static extern bool SetCursorPos(int x, int y);
[DllImport("user32.dll", SetLastError = true)] public static extern bool GetClipCursor(out RECT rect);
[DllImport("user32.dll", SetLastError = true)] public static extern bool ClipCursor(ref RECT rect);
[DllImport("user32.dll", SetLastError = true)] public static extern bool ClipCursor(IntPtr none);
'@
    # Physical pixels, as Tongs reports the window, whatever the display scaling.
    [EtchCapture.Mouse]::SetThreadDpiAwarenessContext([IntPtr]-4) | Out-Null
    function Assert-Win32([bool]$Ok, [string]$What) {
        if (-not $Ok) { throw [ComponentModel.Win32Exception]::new("$What failed: Win32 error $([Runtime.InteropServices.Marshal]::GetLastWin32Error())") }
    }
    if ($Action -eq 'Pin' -and (-not $PSBoundParameters.ContainsKey('X') -or -not $PSBoundParameters.ContainsKey('Y'))) { throw '-X and -Y are required for Pin' }
    try {
        if ($Action -eq 'Pin') {
            Assert-Win32 ([EtchCapture.Mouse]::SetCursorPos($X, $Y)) 'SetCursorPos'
            $r = New-Object EtchCapture.Mouse+RECT
            $r.Left = $X; $r.Top = $Y; $r.Right = $X + 1; $r.Bottom = $Y + 1
            Assert-Win32 ([EtchCapture.Mouse]::ClipCursor([ref]$r)) 'ClipCursor'
        }
        if ($Action -eq 'Release') { Assert-Win32 ([EtchCapture.Mouse]::ClipCursor([IntPtr]::Zero)) 'ClipCursor' }
        $p = New-Object EtchCapture.Mouse+POINT
        Assert-Win32 ([EtchCapture.Mouse]::GetCursorPos([ref]$p)) 'GetCursorPos'
        $c = New-Object EtchCapture.Mouse+RECT
        Assert-Win32 ([EtchCapture.Mouse]::GetClipCursor([ref]$c)) 'GetClipCursor'
        $out = [ordered]@{ ok = $true; x = $p.X; y = $p.Y
            clip = [ordered]@{ left = $c.Left; top = $c.Top; right = $c.Right; bottom = $c.Bottom } }
    }
    catch [ComponentModel.Win32Exception] { $out = [ordered]@{ ok = $true; unavailable = $_.Exception.Message } }
    $out | ConvertTo-Json -Compress
    return
}
Import-Module (Join-Path $Lab 'scripts\lib\LabProcess.psm1') -Force
# The lab's game folder (EU4LAB_GAME_DIR, else the detected Steam library); a lab without
# LabPaths.psm1 has it in the default Steam library.
$labPaths = Join-Path $Lab 'scripts\lib\LabPaths.psm1'
if (Test-Path -LiteralPath $labPaths) {
    Import-Module $labPaths -Force
    $steamGame = Get-LabGameDir
} else {
    $steamGame = 'C:\Program Files (x86)\Steam\steamapps\common\Europa Universalis IV'
}
$copy = Join-Path $HostDir 'game'
$exe = Join-Path $copy 'eu4.exe'
$hostFile = Join-Path $HostDir 'host.json'
function Sha([string]$Path) { (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash }
function Slash([string]$Path) { ($Path -replace '\\', '/').TrimEnd('/') + '/' }
function Out-Json($Value) { $Value | ConvertTo-Json -Depth 8 -Compress }

function Assert-Archive([string]$Zip) {
    $sums = Join-Path (Split-Path -Parent $Zip) 'SHA256SUMS.txt'
    if (-not (Test-Path -LiteralPath $sums)) { throw "No SHA256SUMS.txt next to $Zip" }
    $name = Split-Path -Leaf $Zip
    $line = @(Get-Content -LiteralPath $sums | Where-Object { $_ -match "^([0-9A-Fa-f]{64})\s+\*?$([regex]::Escape($name))$" })
    if ($line.Count -ne 1) { throw "SHA256SUMS.txt has no line for $name" }
    $expected = ($line[0] -split '\s+')[0].ToUpperInvariant()
    $actual = Sha $Zip
    if ($actual -ne $expected) { throw "$name has hash $actual, SHA256SUMS.txt says $expected" }
    return $actual
}

function Get-HostHashes {
    [ordered]@{
        copyExe    = Sha $exe
        versionDll = Sha (Join-Path $copy 'version.dll')
        anvilToml  = Sha (Join-Path $copy 'anvil\anvil.toml')
        tongsSettings = Sha (Join-Path $copy 'anvil\data\tongs\settings.toml')
        plugins    = @(Get-ChildItem (Join-Path $copy 'anvil\plugins') -Recurse -File |
                Where-Object { $_.Extension -in '.dll', '.toml' } | Sort-Object FullName | ForEach-Object {
                    [ordered]@{ path = $_.FullName.Substring($copy.Length + 1); sha256 = Sha $_.FullName } })
    }
}

function Assert-Host {
    if (-not (Test-Path -LiteralPath $hostFile)) { throw "$hostFile is missing; run -Action Prepare first" }
    $expected = Get-Content -LiteralPath $hostFile -Raw | ConvertFrom-Json
    # A host prepared while the Steam folder had no Anvil has an `anvil` folder and a version.dll
    # of its own (hashed below), so a player's Anvil installed there later does not reach it. Only
    # a copy whose `anvil` is a link (prepared before Prepare refused such a folder) would share it.
    $copyAnvil = Get-Item -LiteralPath (Join-Path $copy 'anvil') -ErrorAction SilentlyContinue
    if (-not $copyAnvil -or -not $copyAnvil.PSIsContainer) { throw "The copy has no anvil folder: $copy" }
    if ($copyAnvil.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "The copy's anvil folder is a link: $($copyAnvil.FullName)" }
    Assert-LabPreflight | Out-Null
    Assert-LabPreflight -ExePath $exe -ExpectedHash $expected.hashes.copyExe | Out-Null
    foreach ($j in Get-ChildItem -LiteralPath $copy -Directory | Where-Object Name -ne 'anvil') {
        if (-not ($j.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw "Not a junction: $($j.FullName)" }
    }
    $now = Get-HostHashes
    if ((Out-Json $now) -ne (Out-Json $expected.hashes)) { throw "The host install differs from $hostFile" }
    Assert-NoGameRunning -ExePath $exe | Out-Null
    return $expected
}

switch ($Action) {
    'Lock' {
        if (-not $Owner -or -not $HolderPid) { throw '-Owner and -HolderPid are required for Lock' }
        $held = Get-LabGameLock
        $inherited = [bool]($held -and -not $held.Stale -and $held.Token -and $held.Token -ceq $env:EU4LAB_GAME_LOCK_TOKEN)
        if (-not $inherited) { $held = Enter-LabGameLock -Owner $Owner -Minutes $Minutes -HolderPid $HolderPid }
        Out-Json ([ordered]@{ ok = $true; token = $held.Token; owner = $held.Owner; inherited = $inherited
                expiresUtc = $held.ExpiresUtc.ToString('o') })
    }
    'Unlock' {
        if (-not $Token) { throw '-Token is required for Unlock' }
        Out-Json ([ordered]@{ ok = $true; released = [bool](Exit-LabGameLock -Token $Token) })
    }
    'Prepare' {
        if (-not $AnvilZip -or -not $TongsZip) { throw '-AnvilZip and -TongsZip are required for Prepare' }
        if (Test-Path -LiteralPath $HostDir) { throw "$HostDir exists; remove it first to prepare again" }
        $anvilSha = Assert-Archive $AnvilZip
        $tongsSha = Assert-Archive $TongsZip
        if (-not $BellowsZip) {
            $labBellows = Join-Path $Lab 'scripts\lib\LabBellows.psm1'
            if (-not (Test-Path -LiteralPath $labBellows)) { throw "-BellowsZip is required: this lab has no $labBellows to fetch the newest release" }
            Import-Module $labBellows -Force
            $BellowsZip = (Get-LabStableBellows).Zip
        }
        $bellowsSha = Assert-Archive $BellowsZip
        Assert-LabPreflight | Out-Null
        New-Item -ItemType Directory $copy, (Join-Path $HostDir 'profiles') | Out-Null
        # An Anvil the player installed in the Steam folder (`anvil`, version.dll, AnvilManager.exe:
        # whatever the archive has at its top) stays out of the copy: as a junction the archives and
        # settings would be written into it. The copy gets its own from the archive below, and the
        # Steam folder is only read.
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        $zip = [IO.Compression.ZipFile]::OpenRead((Resolve-Path -LiteralPath $AnvilZip).ProviderPath)
        try { $anvilTop = @($zip.Entries | ForEach-Object { ($_.FullName -split '[\\/]')[0] } | Sort-Object -Unique) }
        finally { $zip.Dispose() }
        foreach ($d in Get-ChildItem -LiteralPath $steamGame -Directory) {
            if ($d.Name -in $anvilTop) { continue }
            New-Item -ItemType Junction -Path (Join-Path $copy $d.Name) -Target $d.FullName | Out-Null
        }
        foreach ($f in Get-ChildItem -LiteralPath $steamGame -File) {
            if ($f.Name -like 'launcher-installer*' -or $f.Name -eq 'userdir.txt' -or $f.Name -in $anvilTop) { continue }
            Copy-Item -LiteralPath $f.FullName (Join-Path $copy $f.Name)
        }
        Expand-Archive -LiteralPath $AnvilZip -DestinationPath $copy
        # Both archives have a SHA256SUMS.txt of their own files at the top, so -Force.
        foreach ($plugin in $TongsZip, $BellowsZip) {
            Expand-Archive -LiteralPath $plugin -DestinationPath (Join-Path $copy 'anvil\plugins') -Force
        }
        # An Anvil older than Bellows asks for would leave it out with a line in anvil.log only.
        $needs = Select-String (Join-Path $copy 'anvil\plugins\bellows\plugin.toml') -Pattern '^\s*anvil\s*=\s*">=\s*([0-9.]+)"' | Select-Object -First 1
        if ($needs) {
            $anvil = (Get-Item -LiteralPath (Join-Path $copy 'version.dll')).VersionInfo.ProductVersion
            $least = $needs.Matches[0].Groups[1].Value
            if ([version]$anvil -lt [version]$least) { throw "This Bellows needs Anvil $least or later, the archive has $anvil" }
        }
        # anvil-overlay draws notifications over the game, which would end up in the screenshots.
        $anvilToml = Join-Path $copy 'anvil\anvil.toml'
        $toml = [IO.File]::ReadAllText($anvilToml)
        if ($toml -notmatch '(?m)^disabled_plugins = \[\]') { throw "$anvilToml has no empty disabled_plugins" }
        [IO.File]::WriteAllText($anvilToml, ($toml -replace '(?m)^disabled_plugins = \[\]', 'disabled_plugins = ["anvil-overlay"]'))
        $data = Join-Path $copy 'anvil\data\tongs'
        New-Item -ItemType Directory $data -Force | Out-Null
        # No game_calls: from Tongs 0.35 it is a retired setting, which Anvil 1.23 moves into anvil.toml at the
        # first start, and the host would then differ from host.json. Game calls are off by default either way.
        Set-Content (Join-Path $data 'settings.toml') @('enabled = true', 'input = true') -Encoding ascii
        $hostInfo = [ordered]@{
            created = (Get-Date).ToUniversalTime().ToString('o')
            archives = [ordered]@{ anvil = [ordered]@{ file = (Split-Path -Leaf $AnvilZip); sha256 = $anvilSha }
                tongs = [ordered]@{ file = (Split-Path -Leaf $TongsZip); sha256 = $tongsSha }
                bellows = [ordered]@{ file = (Split-Path -Leaf $BellowsZip); sha256 = $bellowsSha } }
            hashes = Get-HostHashes
        }
        $hostInfo | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $hostFile -Encoding utf8NoBOM
        Out-Json ([ordered]@{ ok = $true; host = $HostDir; copyExe = $hostInfo.hashes.copyExe })
    }
    'Check' {
        Assert-Host | Out-Null
        Out-Json ([ordered]@{ ok = $true; exe = $exe; copyExe = (Sha $exe); originalExe = (Sha (Join-Path $steamGame 'eu4.exe')) })
    }
    'Start' {
        if (-not $ProfileDir) { throw '-ProfileDir is required for Start' }
        Assert-Host | Out-Null
        # -userdir= takes the rest of the command line as its path, so it comes last.
        $arguments = @()
        if ($Save) {
            if (-not (Test-Path -LiteralPath (Join-Path $ProfileDir "save games\$Save"))) { throw "The profile has no save $Save" }
            $arguments += "continue=$Save"
        }
        $arguments += "-userdir=$(Slash ([IO.Path]::GetFullPath($ProfileDir)))"
        $game = Start-LabGame -ExePath $exe -WorkingDirectory $copy -ArgumentList $arguments -AffinityMask 0xFE
        try {
            $out = ConvertTo-VerifiedSessionRecord $game
            # A FILETIME has more digits than a JSON reader's double keeps exactly: pass it as text.
            $out['creationFileTimeUtc'] = [string]$game.CreationFileTimeUtc
            $out['creationUnixMs'] = [DateTimeOffset]::new($game.CreationUtc).ToUnixTimeMilliseconds()
            $out['affinityMask'] = ('0x{0:X}' -f $game.AffinityMask)
            $out['arguments'] = $arguments
            Out-Json $out
        }
        finally { Close-VerifiedSession $game }
    }
    'Stop' {
        if (-not $Record) { throw '-Record is required for Stop' }
        $saved = Get-Content -LiteralPath $Record -Raw | ConvertFrom-Json
        $outcome = $null; $children = @(); $reporters = @(); $openError = $null
        # Anvil's crash reports of this start (a crash before readiness also puts Anvil into safe mode).
        $since = [DateTime]::FromFileTimeUtc([int64]$saved.creationFileTimeUtc)
        $crashDir = Join-Path $copy 'anvil\crashes'
        $anvilCrashes = @(if (Test-Path -LiteralPath $crashDir) {
                Get-ChildItem -LiteralPath $crashDir -Filter *.txt | Where-Object { $_.LastWriteTimeUtc -ge $since } | ForEach-Object Name })
        $game = $null
        try { $game = Open-VerifiedSession -Record $saved }
        catch { $openError = $_.Exception.Message }
        if ($game) {
            try {
                $outcome = Stop-VerifiedSession $game
                $children = @(Stop-RestartedGame -Session $game -ExePath $saved.imagePath)
                $reporters = @(Get-CimInstance Win32_Process -Filter "ParentProcessId = $($game.Pid) AND Name = 'CrashReporter.exe'" |
                        ForEach-Object { [int]$_.ProcessId })
            }
            finally { Close-VerifiedSession $game }
        }
        Out-Json ([ordered]@{
                ok = ($null -ne $game -and $outcome -in 'terminated', 'already-exited') -or ($null -eq $game -and @(Get-RunningLabGame -ExePath $saved.imagePath | Where-Object Id -eq ([int]$saved.pid)).Count -eq 0)
                outcome = $outcome; openError = $openError; restartedChildren = $children; crashReporters = $reporters
                anvilCrashes = $anvilCrashes
                gamesRunningAfter = @(Get-RunningLabGame -ExePath $saved.imagePath | ForEach-Object { $_.Id })
            })
    }
}
