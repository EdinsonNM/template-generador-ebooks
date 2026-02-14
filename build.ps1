
# Script de construccion para Windows (PowerShell)

Write-Host "Generando EPUB..." -ForegroundColor Cyan

# Asegurar que el directorio dist existe
if (-not (Test-Path "dist")) {
    New-Item -ItemType Directory -Force -Path "dist" | Out-Null
}

# Recolectar archivos markdown
$files = @()
if (Test-Path "frontmatter\*.md") {
    $files += Get-ChildItem "frontmatter\*.md" | ForEach-Object { $_.FullName }
}
if (Test-Path "storyline\*.md") {
    $files += Get-ChildItem "storyline\*.md" | ForEach-Object { $_.FullName }
}

Write-Host "Archivos encontrados: $($files.Count)" -ForegroundColor Green

if ($files.Count -eq 0) {
    Write-Host "❌ No se encontraron archivos markdown en 'frontmatter' o 'chapters'." -ForegroundColor Red
    exit 1
}

# Ejecutar Pandoc
# Nota: La ruta de recursos usa punto y coma (;) como separador en Windows
# Se deben comillas para evitar que PowerShell interprete el punto y coma
pandoc $files `
    --metadata-file=metadata.yaml `
    --css=styles.css `
    --toc `
    "--resource-path=.;assets/images" `
    -o "dist/developer-aumentado.epub"

if ($LASTEXITCODE -eq 0) {
    Write-Host "Build completo" -ForegroundColor Green
}
else {
    Write-Host "Error en el build" -ForegroundColor Red
    exit $LASTEXITCODE
}
