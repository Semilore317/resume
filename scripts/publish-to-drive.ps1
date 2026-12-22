[CmdletBinding()]
param(
    [string]$Destination = 'G:\My Drive\Resume\Latest',
    [string]$Variants = 'general trading optiver autodesk fintech career_fair meta_pe meta_network jump_systems jump_ui linux_systems python_engineering'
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

        $latestPath = Join-Path $Destination $pdf.Name
        Copy-Item -LiteralPath $pdf.FullName -Destination $latestPath -Force
        Write-Output "Published $($pdf.Name)"
        $published++
    }
}

$firmVariants = @(
    @{ Variant = 'fintech'; Name = 'Scale_AI' },
    @{ Variant = 'meta_pe'; Name = 'NVIDIA' },
    @{ Variant = 'meta_network'; Name = 'Cloudflare' }
)
$firmSourceDirectory = Join-Path $repoRoot 'out\for-firms'

foreach ($firmVariant in $firmVariants) {
    if ($variantNames -contains $firmVariant.Variant) {
        $firmName = "Abraham_Bankole_Resume_$($firmVariant.Name).pdf"
        $firmPdf = Get-Item -LiteralPath (Join-Path $firmSourceDirectory $firmName)

        foreach ($targetDirectory in @(
            $Destination,
            (Join-Path $Destination 'without-instructor'),
            (Join-Path $Destination 'with-instructor')
        )) {
            Copy-Item -LiteralPath $firmPdf.FullName -Destination (Join-Path $targetDirectory $firmName) -Force
            Write-Output "Published $firmName to $targetDirectory"
            $published++
        }
    }
}

Write-Output "Published $published resume PDFs to $Destination"
