$ErrorActionPreference = 'Stop'
$infraRoot = $PSScriptRoot
$downloadRoot = Join-Path $infraRoot 'downloads'
$runtimeRoot = Join-Path $infraRoot 'runtime'
New-Item -ItemType Directory -Force -Path $downloadRoot, $runtimeRoot | Out-Null

$downloads = [ordered]@{
    'nacos.zip'   = 'https://download.nacos.io/nacos-server/nacos-server-2.5.2.zip'
    'erlang.exe'  = 'https://gh.ddlc.top/https://github.com/erlang/otp/releases/download/OTP-27.3.4.8/otp_win64_27.3.4.8.exe'
    'rabbitmq.exe'= 'https://gh.ddlc.top/https://github.com/rabbitmq/rabbitmq-server/releases/download/v4.2.5/rabbitmq-server-4.2.5.exe'
}
$expectedSizes = @{
    'nacos.zip'    = 153773231
    'erlang.exe'   = 139796512
    'rabbitmq.exe' = 23099568
}
$expectedHashes = @{
    'nacos.zip'    = @{ Algorithm = 'MD5'; Value = '2d282badda1f0758ee4c7beaf18cc28f' }
    'erlang.exe'   = @{ Algorithm = 'SHA256'; Value = '7992f44268856bfa7ac3fe14e9e49ce646c67a3bf3cc4c010f5167c260a24285' }
    'rabbitmq.exe' = @{ Algorithm = 'SHA256'; Value = '7f36c7199d12eb76f1560a850b821c3d1508b4c58020c6646e3bd7384eca0dd2' }
}

foreach ($entry in $downloads.GetEnumerator()) {
    $target = Join-Path $downloadRoot $entry.Key
    if ((Test-Path -LiteralPath $target) -and (Get-Item -LiteralPath $target).Length -ne $expectedSizes[$entry.Key]) {
        Remove-Item -LiteralPath $target -Force
    }
    if (-not (Test-Path -LiteralPath $target)) {
        Write-Host "Downloading $($entry.Key)..."
        if ($entry.Key -in @('nacos.zip', 'erlang.exe', 'rabbitmq.exe')) {
            & "$infraRoot\download-range.ps1" -Url $entry.Value -Destination $target
        } else {
            Invoke-WebRequest -UseBasicParsing -Uri $entry.Value -OutFile $target
        }
    }
    $hashSpec = $expectedHashes[$entry.Key]
    $actualHash = (Get-FileHash -LiteralPath $target -Algorithm $hashSpec.Algorithm).Hash.ToLowerInvariant()
    if ($actualHash -ne $hashSpec.Value) { throw "Checksum mismatch: $($entry.Key)" }
}

if (-not (Test-Path "$runtimeRoot\nacos")) {
    Expand-Archive -LiteralPath "$downloadRoot\nacos.zip" -DestinationPath "$runtimeRoot\nacos" -Force
}

$erlangHome = "$runtimeRoot\erlang"
if (-not (Test-Path "$erlangHome\bin\erl.exe")) {
    Start-Process -FilePath "$downloadRoot\erlang.exe" -ArgumentList @('/S', "/D=$erlangHome") -Wait
}
$rabbitHome = "$runtimeRoot\rabbitmq"
$rabbitServer = Get-ChildItem $rabbitHome -Recurse -Filter rabbitmq-server.bat -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $rabbitServer) {
    $env:ERLANG_HOME = $erlangHome
    Start-Process -FilePath "$downloadRoot\rabbitmq.exe" -ArgumentList @('/S', "/D=$rabbitHome") -Wait
}

Write-Host 'Infrastructure runtime is ready.' -ForegroundColor Green
