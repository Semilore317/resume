[CmdletBinding()]
param(
    [string]$Destination = 'G:\My Drive\Resume\Latest',
    [string]$Variants = 'general trading optiver fintech health_insurance career_fair meta_pe meta_network'
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $Destination -PathType Container)) {
    throw "Google Drive destination was not found: $Destination"
}

$repoRoot = Split-Path -Parent $PSScriptRoot
$published = 0
$variantNames = $Variants.Split(' ', [System.StringSplitOptions]::RemoveEmptyEntries)

$sourceSets = @(
    'without-instructor',
    'with-instructor'
)

foreach ($sourceSet in $sourceSets) {
    $sourceDirectory = Join-Path $repoRoot "out\$sourceSet"
    $destinationDirectory = Join-Path $Destination $sourceSet
    New-Item -ItemType Directory -Path $destinationDirectory -Force | Out-Null

    foreach ($variant in $variantNames) {
        $pdf = Get-Item -LiteralPath (Join-Path $sourceDirectory "Abraham_Bankole_Resume_$variant.pdf")
        $destinationPath = Join-Path $destinationDirectory $pdf.Name
        Copy-Item -LiteralPath $pdf.FullName -Destination $destinationPath -Force
        Write-Output "Published $sourceSet\$($pdf.Name)"
        $published++
    }
}

Write-Output "Published $published resume PDFs to $Destination"
