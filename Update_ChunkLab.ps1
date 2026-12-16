# Differential Equations ChunkLab: best-effort GitHub update, then the .bat launcher opens index.html.
# Keep student progress in the browser (lesson-specific storage keys); never write it to Git.
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $MyInvocation.MyCommand.Path
$stateDir = Join-Path $env:LOCALAPPDATA 'DifferentialEquationsChunkLab'
try { New-Item -Path $stateDir -ItemType Directory -Force | Out-Null } catch { exit 0 }
$logFile = Join-Path $stateDir 'last-update.txt'
function Write-Status($message) {
    try { ('{0}  {1}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $message) | Set-Content -Path $logFile -Encoding UTF8 } catch {}
}
try {
    if (-not (Test-Path (Join-Path $repo '.git'))) { Write-Status 'Skipped: this folder is not a Git clone.'; exit 0 }
    $git = $null
    $cmd = Get-Command git.exe -ErrorAction SilentlyContinue
    if ($cmd) { $git = $cmd.Source }
    if (-not $git) {
        $desktopRoot = Join-Path $env:LOCALAPPDATA 'GitHubDesktop'
        $apps = @(Get-ChildItem -Path $desktopRoot -Directory -Filter 'app-*' -ErrorAction SilentlyContinue | Sort-Object Name -Descending)
        foreach ($app in $apps) {
            foreach ($rel in @('resources\app\git\cmd\git.exe','resources\app\git\mingw64\bin\git.exe','resources\app\git\bin\git.exe')) {
                $candidate = Join-Path $app.FullName $rel
                if (Test-Path $candidate) { $git = $candidate; break }
            }
            if ($git) { break }
        }
    }
    if (-not $git) { Write-Status 'Skipped: Git executable not found. Use GitHub Desktop > Fetch origin / Pull origin.'; exit 0 }
    $env:GIT_TERMINAL_PROMPT = '0'
    $env:GCM_INTERACTIVE = 'Never'
    # FF-only cannot rewrite local commits. A conflict or missing authentication leaves local lessons intact.
    $args = '-C "' + $repo.Replace('"','') + '" -c credential.interactive=never pull --ff-only'
    $proc = Start-Process -FilePath $git -ArgumentList $args -PassThru -WindowStyle Hidden
    if (-not $proc.WaitForExit(12000)) {
        try { $proc.Kill() } catch {}
        Write-Status 'Update timed out after 12 seconds. Local course still launches.'
    } elseif ($proc.ExitCode -eq 0) {
        Write-Status 'GitHub update succeeded (or already current).'
    } else {
        Write-Status ('Update skipped/failed (Git exit code {0}). Check GitHub Desktop for authentication or local changes.' -f $proc.ExitCode)
    }
} catch { Write-Status ('Update skipped: ' + $_.Exception.Message) }

