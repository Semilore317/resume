[CmdletBinding()]
param(
    [string]$Destination = 'G:\My Drive\Resume\Latest',
    [string]$Variants = 'general trading fintech'
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $Destination -PathType Container)) {
    throw "Google Drive destination was not found: $Destination"
}

$repoRoot = Split-Path -Parent $PSScriptRoot
$published = 0
$variantNames = $Variants.Split(' ', [System.StringSplitOptions]::RemoveEmptyEntries)

$sourceSets = @(
    @{ Directory = 'without-instructor'; Suffix = '' },
    @{ Directory = 'with-instructor'; Suffix = '_with_instructor' }
)

foreach ($sourceSet in $sourceSets) {
    $sourceDirectory = Join-Path $repoRoot "out\$($sourceSet.Directory)"

    foreach ($variant in $variantNames) {
        $pdf = Get-Item -LiteralPath (Join-Path $sourceDirectory "Abraham_Bankole_Resume_$variant.pdf")
        $destinationName = '{0}{1}{2}' -f $pdf.BaseName, $sourceSet.Suffix, $pdf.Extension
        $destinationPath = Join-Path $Destination $destinationName
        Copy-Item -LiteralPath $pdf.FullName -Destination $destinationPath -Force
        Write-Output "Published $destinationName"
        $published++
    }
}

Write-Output "Published $published resume PDFs to $Destination"
