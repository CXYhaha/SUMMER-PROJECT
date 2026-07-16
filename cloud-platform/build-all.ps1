$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
$javaHome = if ($env:JAVA_HOME) { $env:JAVA_HOME } else { 'D:\Java\jdk-17' }
$wrapperJar = Join-Path $projectRoot '.mvn\wrapper\maven-wrapper.jar'

& "$javaHome\bin\java.exe" "-Dmaven.multiModuleProjectDirectory=$PSScriptRoot" `
    -cp $wrapperJar org.apache.maven.wrapper.MavenWrapperMain -ntp `
    -s "$PSScriptRoot\maven-settings.xml" -f "$PSScriptRoot\pom.xml" clean package -DskipTests

Push-Location "$PSScriptRoot\vue3-app"
try {
    npm.cmd run build
} finally {
    Pop-Location
}
