param([string]$OutputDirectory = 'dist/escritorio')

$ErrorActionPreference = 'Stop'
$Project = Split-Path -Parent $PSScriptRoot
Push-Location $Project
try {
    $ExecutableName = 'RutasCiclistas-Windows'
    $WebSource = Join-Path $Project 'src/app/ui/streamlit_app.py'
    & '.\.venv\Scripts\python.exe' -m PyInstaller --noconfirm --onefile --windowed `
        --name $ExecutableName --specpath build --workpath build --distpath $OutputDirectory `
        --paths src --collect-all streamlit --collect-all streamlit_folium `
        --collect-data app.services `
        --hidden-import app.ui.streamlit_app `
        --recursive-copy-metadata streamlit --copy-metadata osmnx `
        --add-data "${WebSource}:web" scripts/desktop_entry.py
    if ($LASTEXITCODE -ne 0) { throw "No se pudo generar $ExecutableName.exe." }
    $Executable = Get-Item -LiteralPath (Join-Path $OutputDirectory "$ExecutableName.exe")
    Write-Output "Ejecutable para distribuir: $($Executable.FullName)"
} finally {
    Pop-Location
}
