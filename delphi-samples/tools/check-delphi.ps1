<#
Checks the Delphi samples with a real Delphi (Windows PowerShell 5.1, ASCII only).

The Community Edition refuses dcc32/dcc64 on the command line, so each sample is
built by the IDE itself: bds.exe -b main.dproj. The IDE writes main.err when the
build ends but does not exit, so this script then stops the IDE it started. After
a failed compile the IDE waits on its build dialog; the script presses OK there.

  .\check-delphi.ps1 -Trial             10 samples (5 accepted, 5 hold)
  .\check-delphi.ps1 -Id s2-00141,...   only these samples
  .\check-delphi.ps1 -Path accepted/s2-*  samples whose path in index.tsv matches
  .\check-delphi.ps1 -All               every sample in index.tsv
  Add -Jobs 3 to run three IDEs at a time.

Samples already in results.tsv are skipped, so a stopped run can be resumed by
giving the same command again. Use -Redo to run the selected samples once more.
Close any open Delphi IDE first. The samples themselves are never modified.
#>
[CmdletBinding()]
param(
    [switch]$Trial,
    [switch]$All,
    [string[]]$Id,
    [string]$Path,
    [ValidateRange(1, 8)][int]$Jobs = 1,
    [string]$PartFile,  # internal: the ids for one of several parallel jobs
    [switch]$Redo,
    [int]$BuildTimeoutSec = 45,
    [int]$RunTimeoutSec = 10
)
Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$samples = Split-Path -Parent $PSScriptRoot
$results = Join-Path $samples 'results'
$logs    = Join-Path $results 'logs'
$tsv     = Join-Path $results 'results.tsv'
$utf8    = New-Object Text.UTF8Encoding($false)
$utf8Strict = New-Object Text.UTF8Encoding($false, $true)
$ansi    = [Text.Encoding]::Default
$header  = "id`tpath`tcompile`tfirst_error`trun`texit_code"
$trialIds = @('p1-00001', 'cf-00121', 'cs-00134', 'cs-00140', 'p3-00079')

# ---- Delphi ----------------------------------------------------------------
$reg = Get-ChildItem 'HKLM:\Software\WOW6432Node\Embarcadero\BDS' |
    Sort-Object { [double]$_.PSChildName } | Select-Object -Last 1
if (-not $reg) { throw 'Delphi not found.' }
$bdsRoot = $reg.GetValue('RootDir').TrimEnd('\')
$bdsExe  = Join-Path $bdsRoot 'bin\bds.exe'
$workRoot = Join-Path ([IO.Path]::GetFullPath($env:TEMP)) 'delphi-check'

$dproj = @'
<Project xmlns="http://schemas.microsoft.com/developer/msbuild/2003">
  <PropertyGroup>
    <ProjectGuid>{6B0E7C52-3C0B-4B0E-9C55-0D5A3E1F0141}</ProjectGuid>
    <MainSource>main.dpr</MainSource>
    <Base>True</Base>
    <Config Condition="'$(Config)'==''">Release</Config>
    <Platform Condition="'$(Platform)'==''">Win32</Platform>
    <TargetedPlatforms>1</TargetedPlatforms>
    <AppType>Console</AppType>
    <FrameworkType>None</FrameworkType>
    <ProjectVersion>20.3</ProjectVersion>
    <DCC_DCCCompiler>DCC32</DCC_DCCCompiler>
    <DCC_ConsoleTarget>true</DCC_ConsoleTarget>
    <DCC_CodePage>65001</DCC_CodePage>
    <DCC_Namespace>System;System.Win;Winapi</DCC_Namespace>
    <DCC_ExeOutput>.</DCC_ExeOutput>
    <DCC_DcuOutput>.</DCC_DcuOutput>
  </PropertyGroup>
  <ItemGroup>
    <DelphiCompile Include="$(MainSource)"><MainSource>MainSource</MainSource></DelphiCompile>
    <BuildConfiguration Include="Release"><Key>Base</Key></BuildConfiguration>
  </ItemGroup>
  <ProjectExtensions>
    <Borland.Personality>Delphi.Personality.12</Borland.Personality>
    <Borland.ProjectType>Console</Borland.ProjectType>
    <BorlandProject><Delphi.Personality><Source><Source Name="MainSource">main.dpr</Source></Source></Delphi.Personality><Platforms><Platform value="Win32">True</Platform></Platforms></BorlandProject>
    <ProjectFileVersion>12</ProjectFileVersion>
  </ProjectExtensions>
  <Import Project="$(BDS)\Bin\CodeGear.Delphi.Targets" Condition="Exists('$(BDS)\Bin\CodeGear.Delphi.Targets')"/>
</Project>
'@

# ---- Helpers ---------------------------------------------------------------
Add-Type @"
using System; using System.Text; using System.Runtime.InteropServices;
public static class BuildDialog {
  delegate bool Proc(IntPtr h, IntPtr l);
  [DllImport("user32.dll")] static extern bool EnumWindows(Proc p, IntPtr l);
  [DllImport("user32.dll")] static extern bool EnumChildWindows(IntPtr h, Proc p, IntPtr l);
  [DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
  [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] static extern bool PostMessage(IntPtr h, uint m, IntPtr w, IntPtr l);
  [DllImport("user32.dll", CharSet = CharSet.Unicode)] static extern int GetClassName(IntPtr h, StringBuilder s, int n);
  [DllImport("user32.dll", CharSet = CharSet.Unicode)] static extern IntPtr SendMessageTimeout(
    IntPtr h, uint m, IntPtr w, StringBuilder l, uint flags, uint ms, out IntPtr r);
  static string Class(IntPtr h) { var s = new StringBuilder(256); GetClassName(h, s, 256); return s.ToString(); }
  static string Text(IntPtr h) {
    var s = new StringBuilder(256); IntPtr r;
    SendMessageTimeout(h, 0x000D, (IntPtr)256, s, 2, 500, out r); return s.ToString(); // WM_GETTEXT
  }
  // Presses OK on the finished build dialog of this process only. While compiling, the button is not "OK".
  public static void PressOk(int pid) {
    EnumWindows((h, l) => {
      uint p; GetWindowThreadProcessId(h, out p);
      if (p == pid && IsWindowVisible(h) && Class(h) == "TProgressForm")
        EnumChildWindows(h, (c, m) => {
          if (Class(c) == "TButton" && Text(c) == "OK") PostMessage(c, 0x00F5, IntPtr.Zero, IntPtr.Zero); // BM_CLICK
          return true;
        }, IntPtr.Zero);
      return true;
    }, IntPtr.Zero);
  }
  public static string Windows(int pid) {
    var s = new StringBuilder();
    EnumWindows((h, l) => {
      uint p; GetWindowThreadProcessId(h, out p);
      if (p == pid && IsWindowVisible(h)) s.Append("[" + Class(h) + ": " + Text(h) + "] ");
      return true;
    }, IntPtr.Zero);
    return s.ToString();
  }
}
"@

# With a UTF-8 console, .NET would put a BOM in front of the redirected stdin.
if ([Console]::InputEncoding.GetPreamble().Length) { [Console]::InputEncoding = $utf8 }

function Hide-Private([string]$text, [string]$work) {
    # Longest paths first; the repository is public.
    $pairs = @(@($work, '<WORK>'), @($workRoot, '<WORK>'), @($samples, '<SAMPLES>'),
               @($bdsRoot, '<BDS>'), @($env:USERPROFILE, '<USERPROFILE>'))
    foreach ($p in $pairs) {
        if ($p[0]) { $text = [regex]::Replace($text, [regex]::Escape($p[0]), $p[1], 'IgnoreCase') }
    }
    $text = [regex]::Replace($text, '(?i)[a-z]:\\Users\\[^\\/:*?"<>|;\s]+', '<USERPROFILE>')
    foreach ($n in @($env:USERNAME, $env:COMPUTERNAME)) {
        if ($n) { $text = [regex]::Replace($text, '(?<![A-Za-z0-9])' + [regex]::Escape($n) + '(?![A-Za-z0-9])', '<NAME>', 'IgnoreCase') }
    }
    return $text
}

function Read-Shared([string]$path) {
    # $null while the file is missing or still locked by the IDE.
    try { $b = [IO.File]::ReadAllBytes($path) } catch { return $null }
    try { return $utf8Strict.GetString($b).TrimStart([char]0xFEFF) } catch { return $ansi.GetString($b) }
}

function Stop-Tree([Diagnostics.Process]$p) {
    if (-not $p.HasExited) {
        & "$env:SystemRoot\System32\taskkill.exe" /T /F /PID $p.Id | Out-Null
        [void]$p.WaitForExit(10000)
    }
}

function Invoke-Build([string]$work) {
    # Returns the IDE's build log, or $null if the IDE did not finish the build.
    [IO.File]::WriteAllText((Join-Path $work 'main.dproj'), $dproj, $utf8)
    $err = Join-Path $work 'main.err'
    $ide = Start-Process $bdsExe -ArgumentList '-b main.dproj' -WorkingDirectory $work -WindowStyle Minimized -PassThru
    try {
        $sw = [Diagnostics.Stopwatch]::StartNew()
        while ($sw.Elapsed.TotalSeconds -lt $BuildTimeoutSec) {
            Start-Sleep -Milliseconds 200
            $text = Read-Shared $err
            # The last line of a finished log is the elapsed time, in any language.
            if ($text -and $text.TrimEnd() -match '\d\d:\d\d:\d\d(\.\d+)?$') { return $text }
            if ($ide.HasExited) { break }
            [BuildDialog]::PressOk($ide.Id)
        }
        Write-Warning "IDE windows: $([BuildDialog]::Windows($ide.Id))"
        return $null
    } finally { Stop-Tree $ide }
}

function Invoke-Program([string]$work) {
    $psi = New-Object Diagnostics.ProcessStartInfo (Join-Path $work 'main.exe')
    $psi.WorkingDirectory = $work
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.RedirectStandardInput = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $p = [Diagnostics.Process]::Start($psi)
    $out = New-Object IO.MemoryStream
    $er  = New-Object IO.MemoryStream
    $t1 = $p.StandardOutput.BaseStream.CopyToAsync($out)
    $t2 = $p.StandardError.BaseStream.CopyToAsync($er)
    $inBytes = [byte[]]@()
    $stdin = Join-Path $work 'stdin.txt'
    if (Test-Path -LiteralPath $stdin) { $inBytes = [IO.File]::ReadAllBytes($stdin) }
    $t3 = $p.StandardInput.BaseStream.WriteAsync($inBytes, 0, $inBytes.Length)
    try { [void]$t3.Wait($RunTimeoutSec * 1000); $p.StandardInput.Close() } catch { } # program may not read it all
    $done = $p.WaitForExit($RunTimeoutSec * 1000)
    if (-not $done) { Stop-Tree $p }
    try { [void][Threading.Tasks.Task]::WaitAll(@($t1, $t2), 5000) } catch { }
    return [pscustomobject]@{ TimedOut = -not $done; ExitCode = $p.ExitCode; Out = $out.ToArray(); Err = $er.ToArray() }
}

function Get-Normal([string]$s) {
    return ((($s.TrimStart([char]0xFEFF) -replace "`r`n?", "`n") -split "`n" | ForEach-Object { $_.TrimEnd() }) -join "`n").TrimEnd()
}

function Get-Text([byte[]]$b) {
    try { return $utf8Strict.GetString($b) } catch { return $ansi.GetString($b) }
}

function Write-Log([string]$name, [string]$text, [string]$work) {
    $clean = (Hide-Private $text $work) -replace "`r`n?", "`n"
    [IO.File]::WriteAllText((Join-Path $logs "$name.txt"), $clean.TrimEnd() + "`n", $utf8)
}

function New-Work([string]$name) {
    $w = Join-Path $workRoot $name
    if (Test-Path -LiteralPath $w) { Remove-Item -LiteralPath $w -Recurse -Force }
    return (New-Item -ItemType Directory -Force $w).FullName
}

function Remove-Work([string]$w) {
    for ($i = 0; $i -lt 10; $i++) {
        try { Remove-Item -LiteralPath $w -Recurse -Force; return } catch { Start-Sleep -Milliseconds 300 }
    }
    Write-Warning "Could not remove $w"
}

# ---- Selection and resume --------------------------------------------------
$index = @([IO.File]::ReadAllLines((Join-Path $samples 'index.tsv'), $utf8) | ConvertFrom-Csv -Delimiter "`t")
if ($PartFile) {
    $part = [IO.File]::ReadAllLines($PartFile)
    $todo = @($index | Where-Object { $part -contains $_.id })
}
elseif ($All) { $todo = $index }
elseif ($Path) { $todo = @($index | Where-Object { $_.path -like $Path }) }
elseif ($Id) {
    $todo = @($index | Where-Object { $Id -contains $_.id })
    if ($todo.Count -ne @($Id | Sort-Object -Unique).Count) { throw 'Unknown id in -Id.' }
}
elseif ($Trial) {
    $todo = @($index | Where-Object { $trialIds -contains $_.id })
    # The first sample of each hold category.
    $todo += @($index | Where-Object { $_.path -like 'hold/*' } | Group-Object { ($_.path -split '/')[1] } |
        ForEach-Object { $_.Group[0] })
}
else { throw 'Give -Trial, -Id, -Path or -All.' }

if (-not $PartFile) { # a parallel job leaves all this to the script that started it
if (Get-Process bds -ErrorAction SilentlyContinue) { throw 'Close the running Delphi IDE first.' }
New-Item -ItemType Directory -Force $logs | Out-Null

$rows = New-Object Collections.Specialized.OrderedDictionary
if (Test-Path -LiteralPath $tsv) {
    foreach ($l in @([IO.File]::ReadAllLines($tsv, $utf8) | Select-Object -Skip 1)) {
        # A line cut off by a stopped run is dropped and that sample runs again.
        if (($l -split "`t").Count -eq 6) { $rows[($l -split "`t")[0]] = $l }
    }
}
if ($Redo) { foreach ($t in $todo) { $rows.Remove($t.id) } }
[IO.File]::WriteAllText($tsv, ((@($header) + @($rows.Values)) -join "`n") + "`n", $utf8)
$todo = @($todo | Where-Object { -not $rows.Contains($_.id) })
Write-Host "To run: $($todo.Count), already done: $($rows.Count)"

# ---- Environment: a small probe program reports the compiler version --------
if ($todo.Count -gt 0) {
    $w = New-Work '_probe'
    [IO.File]::WriteAllText("$w\main.dpr", "program Probe;`r`nbegin`r`n  Writeln(CompilerVersion:0:1, ' ', RTLVersion:0:1);`r`nend.`r`n", $utf8)
    $log = Invoke-Build $w
    if (-not $log -or -not (Test-Path "$w\main.exe")) { throw "The IDE could not build the probe program. Log:`n$log" }
    $ver = (Get-Text (Invoke-Program $w).Out).Trim() -split ' '
    Remove-Work $w
    $fv = (Get-Item $bdsExe).VersionInfo
    $edition = "$($fv.ProductName) (bds.exe), $($reg.GetValue('Edition')) (registry)"
    if ($fv.ProductName -eq 'Personal') { $edition = "Community Edition (bds.exe: Personal, registry: $($reg.GetValue('Edition')))" }
    $envText = @"
# Environment

- Delphi: BDS $($reg.PSChildName), bds.exe $($fv.FileVersion), CompilerVersion $($ver[0]), RTLVersion $($ver[1])
- Edition: $edition
- Compiler: dcc32 (Win32), Release, called by the IDE: ``bds.exe -b main.dproj``.
  This edition refuses dcc32/dcc64 on the command line
  ("This version of the product does not support command line compiling.").
- Main options: ``--codepage:65001 -B -Q -CC -NSSystem;System.Win;Winapi``.
  The IDE also passes its own library paths and default unit aliases.
- Run: stdin.txt if present, otherwise empty input; stopped after $RunTimeoutSec seconds.
- Output is read as UTF-8, or as code page $($ansi.CodePage) when it is not valid UTF-8.
  Delphi writes redirected output in the system code page, so characters outside it are lost.
- ``run`` is ``run-error`` when the exit code is not 0, and ``skipped`` when compile failed.
- OS: Windows $([Environment]::OSVersion.Version)
- Last run: $(Get-Date -Format 'yyyy-MM-dd')
"@
    [IO.File]::WriteAllText((Join-Path $results 'environment.md'), ($envText -replace "`r`n", "`n") + "`n", $utf8)
}
} # not $PartFile

# ---- Parallel jobs ---------------------------------------------------------
$selected = $todo
if (-not $PartFile -and $Jobs -gt 1 -and $todo.Count -gt 1) {
    $children = @()
    try {
        for ($j = 0; $j -lt [Math]::Min($Jobs, $todo.Count); $j++) {
            $pf = Join-Path $workRoot "_part$j.txt"
            $ids = @(for ($k = $j; $k -lt $todo.Count; $k += $Jobs) { $todo[$k].id })
            [IO.File]::WriteAllLines($pf, [string[]]$ids, $utf8)
            $a = "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`" -PartFile `"$pf`" -BuildTimeoutSec $BuildTimeoutSec -RunTimeoutSec $RunTimeoutSec"
            $children += Start-Process powershell.exe -ArgumentList $a -NoNewWindow -PassThru
        }
        foreach ($c in $children) { $c.WaitForExit() }
    } finally { foreach ($c in $children) { Stop-Tree $c } }
    $todo = @()
}

# ---- Main loop -------------------------------------------------------------
$n = 0; $ideFailures = 0; $notRun = @()
foreach ($s in $todo) {
    $n++
    $sw = [Diagnostics.Stopwatch]::StartNew()
    $srcDir = Join-Path $samples ($s.path -replace '/', '\')
    $log = $null
    for ($try = 1; $try -le 2 -and -not $log; $try++) {
        $w = New-Work $s.id
        Get-ChildItem -LiteralPath $srcDir -File |
            Where-Object { $_.Extension -in '.dpr', '.pas', '.inc' -or $_.Name -eq 'stdin.txt' } |
            Copy-Item -Destination $w
        $log = Invoke-Build $w
    }
    if (-not $log) {
        # Not a result about the sample: leave it out, so that a resumed run tries it again.
        $notRun += $s.id; $ideFailures++
        Write-Warning "$($s.id): the IDE did not finish the build; not recorded."
        if ($ideFailures -ge 3) { throw 'The IDE failed 3 times in a row. Stopped.' }
        continue
    }
    $ideFailures = 0

    $changed = @(Get-ChildItem -LiteralPath $srcDir -File | Where-Object { $_.Extension -in '.dpr', '.pas', '.inc' } |
        Where-Object { (Get-FileHash $_.FullName).Hash -ne (Get-FileHash (Join-Path $w $_.Name)).Hash })
    if ($changed) { Write-Warning "$($s.id): the IDE changed its copy of $($changed.Name -join ', ')" }

    $logFile = Join-Path $logs "$($s.id).txt"
    if (Test-Path -LiteralPath $logFile) { Remove-Item -LiteralPath $logFile }
    $compile = 'fail'; $first = ''; $run = 'skipped'; $code = ''
    if (Test-Path -LiteralPath "$w\main.exe") {
        $compile = 'ok'
        $r = Invoke-Program $w
        $code = $r.ExitCode
        $expFile = Join-Path $srcDir 'expected.txt'
        $same = $true
        if (Test-Path -LiteralPath $expFile) {
            $same = (Get-Normal (Get-Text $r.Out)) -ceq (Get-Normal ([IO.File]::ReadAllText($expFile, $utf8)))
        }
        if ($r.TimedOut) { $run = 'timeout'; $code = '' }
        elseif ($r.ExitCode -ne 0) { $run = 'run-error' }
        elseif (-not $same) { $run = 'wrong-output' }
        else { $run = 'ok' }
        if ($run -ne 'ok') {
            $o = Get-Text $r.Out
            if ($o.Length -gt 100000) { $o = $o.Substring(0, 100000) + "`n[cut: $($o.Length) characters]" }
            $t = "run: $run, exit code: $code, output matches expected.txt: $same`n--- stdout`n$o"
            if ($r.Err.Length) { $t += "`n--- stderr`n" + (Get-Text $r.Err) }
            Write-Log $s.id $t $w
        }
    } else {
        $m = @($log -split "`r?`n" | Where-Object { $_ -match '\b[EF]\d{4}\b' })
        if ($m) { $first = $m[0] } else { $first = '(no error line; see the log)' }
        $first = ((Hide-Private $first $w) -replace '\s+', ' ').Trim()
        # Leave out the echoed command lines: local paths, the same for every sample.
        $short = [regex]::Replace(($log -replace "`r`n?", "`n"), '(?m)^(.*"main\.(?:vrc|dpr)".*\n)(?:  .*\n)+', "`$1  (command line left out; see environment.md)`n")
        Write-Log $s.id $short $w
    }
    $line = @($s.id, $s.path, $compile, $first, $run, $code) -join "`t"
    $mutex = New-Object Threading.Mutex($false, 'delphi-check-tsv')
    try { [void]$mutex.WaitOne() } catch [Threading.AbandonedMutexException] { }
    try { [IO.File]::AppendAllText($tsv, "$line`n", $utf8) } finally { $mutex.ReleaseMutex(); $mutex.Dispose() }
    Remove-Work $w
    Write-Host ("[{0}/{1}] {2} compile={3} run={4} {5:0.0}s {6}" -f $n, $todo.Count, $s.id, $compile, $run, $sw.Elapsed.TotalSeconds, $first)
}

# ---- Summary ---------------------------------------------------------------
if ($PartFile) { return }
# Put the lines in the order of index.tsv, whatever order they finished in.
$lines = @{}
foreach ($l in @([IO.File]::ReadAllLines($tsv, $utf8) | Select-Object -Skip 1)) { $lines[($l -split "`t")[0]] = $l }
$sorted = @($index | Where-Object { $lines.ContainsKey($_.id) } | ForEach-Object { $lines[$_.id] })
[IO.File]::WriteAllText($tsv, ((@($header) + $sorted) -join "`n") + "`n", $utf8)
$notRun = @($selected | Where-Object { -not $lines.ContainsKey($_.id) } | ForEach-Object { $_.id })
$done = @([IO.File]::ReadAllLines($tsv, $utf8) | ConvertFrom-Csv -Delimiter "`t")
Write-Host "Recorded: $($done.Count)"
$done | Group-Object { ($_.path -split '/')[0] }, compile, run | Sort-Object Name | ForEach-Object { Write-Host ("  {0,5}  {1}" -f $_.Count, $_.Name) }
if ($notRun) { Write-Warning "Not recorded: $($notRun -join ', ')" }
