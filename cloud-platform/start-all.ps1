$ErrorActionPreference = 'Stop'
$cloudRoot = $PSScriptRoot
$projectRoot = Split-Path $cloudRoot -Parent
$workspaceRoot = Split-Path (Split-Path $projectRoot -Parent) -Parent
$runtime = Join-Path $cloudRoot 'infra\runtime'
$runRoot = Join-Path $cloudRoot 'run'
$logRoot = Join-Path $runRoot 'logs'
New-Item -ItemType Directory -Force -Path $runRoot, $logRoot | Out-Null

function Test-Port([int]$Port) {
    return [bool](Get-NetTCPConnection -State Listen -LocalPort $Port -ErrorAction SilentlyContinue)
}
function Start-Hidden([string]$Name, [string]$File, [string[]]$Arguments, [string]$WorkingDirectory) {
    $out = Join-Path $logRoot "$Name.out.log"
    $err = Join-Path $logRoot "$Name.err.log"
    $process = Start-Process -FilePath $File -ArgumentList $Arguments -WorkingDirectory $WorkingDirectory `
        -WindowStyle Hidden -RedirectStandardOutput $out -RedirectStandardError $err -PassThru
    Set-Content -LiteralPath (Join-Path $runRoot "$Name.pid") -Value $process.Id
    Write-Host "Started $Name (PID $($process.Id))"
}

$redisServer = Get-ChildItem "$runtime\redis" -Recurse -Filter redis-server.exe -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not (Test-Port 6379)) {
    if ($redisServer) {
        Start-Hidden 'redis' $redisServer.FullName @('--port','6379') $redisServer.DirectoryName
    } else {
        Start-Hidden 'redis' 'D:\Java\jdk-17\bin\java.exe' @('-jar', "$cloudRoot\redis-launcher\target\redis-launcher-1.0.0.jar") $cloudRoot
    }
}

$nacosHome = Get-ChildItem "$runtime\nacos" -Directory -Recurse | Where-Object { Test-Path "$($_.FullName)\bin\startup.cmd" } | Select-Object -First 1
if (-not (Test-Port 8848)) {
    if ($nacosHome) {
        $nacosBase = $nacosHome.FullName
        $nacosArgs = @(
            '--add-opens=java.base/java.io=ALL-UNNAMED', '-Xms512m', '-Xmx512m', '-Xmn256m',
            '-Dnacos.standalone=true',
            "-Dloader.path=$nacosBase\plugins,$nacosBase\plugins\health,$nacosBase\plugins\cmdb,$nacosBase\plugins\selector",
            "-Dnacos.home=$nacosBase", '-jar', "$nacosBase\target\nacos-server.jar",
            "--spring.config.additional-location=file:$nacosBase/conf/", "--logging.config=$nacosBase\conf\nacos-logback.xml"
        )
        Start-Hidden 'nacos' 'D:\Java\jdk-17\bin\java.exe' $nacosArgs $nacosBase
    } else {
        throw 'Nacos runtime is missing. Run infra\setup-infra.ps1 first.'
    }
}

$erlangHome = "$runtime\erlang"
$rabbitHome = "$runtime\rabbitmq"
$env:ERLANG_HOME = $erlangHome
$env:RABBITMQ_BASE = "$workspaceRoot\rabbitmq-data"
$env:RABBITMQ_NODENAME = 'summerproject@localhost'
if (-not (Test-Port 5672)) {
    $rabbitBat = Get-ChildItem $rabbitHome -Recurse -Filter rabbitmq-server.bat | Select-Object -First 1
    Start-Hidden 'rabbitmq' 'cmd.exe' @('/c', 'rabbitmq-server.bat') $rabbitBat.DirectoryName
}

$java = 'D:\Java\jdk-17\bin\java.exe'
if (-not (Test-Port 8081)) {
    Start-Hidden 'legacy' $java @('-jar', "$projectRoot\target\springboot707pd-0.0.1-SNAPSHOT.jar") $projectRoot
}
if (-not (Test-Port 9001)) {
    Start-Hidden 'product-service' $java @('-jar', "$cloudRoot\product-service\target\product-service-1.0.0.jar") $cloudRoot
}
if (-not (Test-Port 9002)) {
    Start-Hidden 'recommendation-service' $java @('-jar', "$cloudRoot\recommendation-service\target\recommendation-service-1.0.0.jar") $cloudRoot
}
if (-not (Test-Port 9000)) {
    Start-Hidden 'gateway-service' $java @('-jar', "$cloudRoot\gateway-service\target\gateway-service-1.0.0.jar") $cloudRoot
}
if (-not (Test-Port 5173)) {
    Start-Hidden 'vue3' 'npm.cmd' @('run','dev') "$cloudRoot\vue3-app"
}

Write-Host 'Waiting for services...'
Start-Sleep -Seconds 12
Write-Host 'Vue 3 demo: http://127.0.0.1:5173' -ForegroundColor Green
Write-Host 'Nacos console: http://127.0.0.1:8848/nacos' -ForegroundColor Green
Write-Host 'Gateway API: http://127.0.0.1:9000/api/products' -ForegroundColor Green
