$ErrorActionPreference = 'Stop'

$projectRoot = Split-Path -Parent $PSScriptRoot
$outputDir = Join-Path $projectRoot 'output/pdf'
New-Item -ItemType Directory -Force -Path $outputDir | Out-Null

Push-Location $projectRoot
try {
    foreach ($view in @('N', 'S', 'R', 'all')) {
        $buildDir = Join-Path $projectRoot "build/A2/$view"
        New-Item -ItemType Directory -Force -Path $buildDir | Out-Null
        & latexmk -xelatex -interaction=nonstopmode -halt-on-error `
            -outdir="build/A2/$view" "views/A2_$view.tex"
        if ($LASTEXITCODE -ne 0) {
            throw "LaTeX build failed for A2 view $view."
        }
        $sourcePdf = Join-Path $buildDir "A2_$view.pdf"
        $targetPdf = Join-Path $outputDir "A2_$view.pdf"
        Copy-Item -LiteralPath $sourcePdf -Destination $targetPdf -Force
        Write-Output "Built: $targetPdf"
    }
}
finally {
    Pop-Location
}
