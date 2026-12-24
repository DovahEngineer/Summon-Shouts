# Generate compile_commands.json for VS Code.
# Run this script from the project root, where xmake.lua is located.

$ErrorActionPreference = "Stop"

if (-not (Get-Command xmake -ErrorAction SilentlyContinue)) {
    throw "xmake was not found in PATH. Install xmake or add it to PATH, then try again."
}

& xmake project -k compile_commands .vscode

if ($LASTEXITCODE -ne 0) {
    throw "xmake project generation failed with exit code $LASTEXITCODE."
}

Write-Host "VS Code compile_commands project files generated successfully."
