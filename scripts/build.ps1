[CmdletBinding()]
param(
    [string]$Typst = 'typst',
    [string]$Variants = 'general trading optiver fintech health_insurance career_fair meta_pe meta_network'
)

$ErrorActionPreference = 'Stop'

if (-not (Get-Command $Typst -ErrorAction SilentlyContinue)) {
    $wingetTypst = Join-Path $env:LOCALAPPDATA 'Microsoft\WinGet\Links\typst.exe'

    if (Test-Path -LiteralPath $wingetTypst -PathType Leaf) {
        $Typst = $wingetTypst
    } else {
        throw 'Typst was not found. Install it with: winget install --id Typst.Typst'
    }
}

$repoRoot = Split-Path -Parent $PSScriptRoot
$variantNames = $Variants.Split(' ', [System.StringSplitOptions]::RemoveEmptyEntries)
$builds = @(
    @{ Instructor = 'without'; Directory = 'without-instructor' },
    @{ Instructor = 'with'; Directory = 'with-instructor' }
)

foreach ($build in $builds) {
    $outputDirectory = Join-Path $repoRoot "out\$($build.Directory)"
    New-Item -ItemType Directory -Force -Path $outputDirectory | Out-Null

    foreach ($variant in $variantNames) {
        $output = Join-Path $outputDirectory "Abraham_Bankole_Resume_$variant.pdf"
        & $Typst compile `
            --input "variant=$variant" `
            --input "instructor=$($build.Instructor)" `
            (Join-Path $repoRoot 'resume.typ') `
            $output

        if ($LASTEXITCODE -ne 0) {
            throw "Typst failed while building the $variant variant."
        }

        Write-Output "Built $output"
    }
}
