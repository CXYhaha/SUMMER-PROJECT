$runRoot = Join-Path $PSScriptRoot 'run'
Get-ChildItem $runRoot -Filter *.pid -ErrorAction SilentlyContinue | ForEach-Object {
    $processId = [int](Get-Content -LiteralPath $_.FullName)
    Stop-Process -Id $processId -Force -ErrorAction SilentlyContinue
    Remove-Item -LiteralPath $_.FullName -Force
}
Write-Host 'Project processes have been stopped.'
