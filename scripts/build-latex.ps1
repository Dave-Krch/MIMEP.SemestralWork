[CmdletBinding()]
param(
    [string]$ProjectDirectory = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path,
    [string]$MainFile = 'main.tex',
    [switch]$OpenPdf,
    [switch]$CheckOnly
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Find-Tectonic {
    if ($env:CODEX_TECTONIC_PATH -and
        (Test-Path -LiteralPath $env:CODEX_TECTONIC_PATH -PathType Leaf)) {
        return (Resolve-Path -LiteralPath $env:CODEX_TECTONIC_PATH).Path
    }

    $command = Get-Command 'tectonic.exe' -CommandType Application -ErrorAction SilentlyContinue
    if ($command) {
        return $command.Source
    }

    $windowsApps = Join-Path $env:ProgramFiles 'WindowsApps'
    $runtimePackages = Get-ChildItem -LiteralPath $windowsApps `
        -Directory `
        -Filter 'OpenAI.CodexPrimaryRuntime.*' `
        -ErrorAction SilentlyContinue |
        Sort-Object Name -Descending

    foreach ($package in $runtimePackages) {
        $candidate = Join-Path $package.FullName 'dependencies\native\tectonic\tectonic.exe'
        if (Test-Path -LiteralPath $candidate -PathType Leaf) {
            return $candidate
        }
    }

    return $null
}

$projectRoot = (Resolve-Path -LiteralPath $ProjectDirectory).Path
$mainPath = if ([IO.Path]::IsPathRooted($MainFile)) {
    $MainFile
}
else {
    Join-Path $projectRoot $MainFile
}

if (-not (Test-Path -LiteralPath $mainPath -PathType Leaf)) {
    throw "Main LaTeX file not found: $mainPath"
}

$tectonicPath = Find-Tectonic

if (-not $tectonicPath) {
    $latexmk = Get-Command 'latexmk.exe' -CommandType Application -ErrorAction SilentlyContinue
    if (-not $latexmk) {
        throw @'
No LaTeX compiler was found.

Open the project through Codex so its bundled Tectonic runtime is available,
or install Tectonic and add it to PATH.
'@
    }
}

$compilerPath = if ($tectonicPath) { $tectonicPath } else { $latexmk.Source }

Write-Host 'LaTeX build configuration'
Write-Host "  Project:  $projectRoot"
Write-Host "  Main file: $mainPath"
Write-Host "  Compiler:  $compilerPath"

if ($CheckOnly) {
    exit 0
}

Push-Location $projectRoot
try {
    if ($tectonicPath) {
        & $tectonicPath `
            -X compile `
            --outdir $projectRoot `
            --outfmt pdf `
            --print `
            --untrusted `
            --keep-logs `
            --synctex `
            $mainPath
    }
    else {
        & $latexmk.Source `
            -pdf `
            -interaction=nonstopmode `
            -halt-on-error `
            -file-line-error `
            -synctex=1 `
            $mainPath
    }

    if ($LASTEXITCODE -ne 0) {
        throw "LaTeX compilation failed with exit code $LASTEXITCODE."
    }
}
finally {
    Pop-Location
}

$pdfPath = Join-Path $projectRoot (
    [IO.Path]::GetFileNameWithoutExtension($mainPath) + '.pdf'
)

if (-not (Test-Path -LiteralPath $pdfPath -PathType Leaf)) {
    throw "The compiler completed but did not produce: $pdfPath"
}

Write-Host "Built PDF: $pdfPath"

if ($OpenPdf) {
    Start-Process -FilePath $pdfPath
}
