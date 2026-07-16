param(
    [Parameter(Mandatory = $true)][string]$Url,
    [Parameter(Mandatory = $true)][string]$Destination,
    [int]$Parallel = 16,
    [int]$ChunkSizeMb = 1
)
$ErrorActionPreference = 'Stop'

Add-Type -AssemblyName System.Net.Http
if (-not ('RangeDownloader' -as [type])) {
    Add-Type -ReferencedAssemblies 'System.Net.Http.dll' -TypeDefinition @'
using System;
using System.IO;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Threading.Tasks;

public static class RangeDownloader {
    public static async Task Download(string url, long start, long end, string path) {
        Exception last = null;
        for (int attempt = 1; attempt <= 4; attempt++) {
            try {
                using (var client = new HttpClient()) {
                    client.Timeout = TimeSpan.FromSeconds(45);
                    using (var request = new HttpRequestMessage(HttpMethod.Get, url)) {
                        request.Headers.Range = new RangeHeaderValue(start, end);
                        using (var response = await client.SendAsync(request, HttpCompletionOption.ResponseHeadersRead)) {
                            response.EnsureSuccessStatusCode();
                            using (var input = await response.Content.ReadAsStreamAsync())
                            using (var output = new FileStream(path, FileMode.Create, FileAccess.Write, FileShare.None)) {
                                await input.CopyToAsync(output);
                            }
                        }
                    }
                }
                return;
            } catch (Exception ex) {
                last = ex;
                if (File.Exists(path)) File.Delete(path);
                System.Threading.Thread.Sleep(attempt * 1000);
            }
        }
        throw last;
    }
}
'@
}

$headClient = [Net.Http.HttpClient]::new()
$headRequest = [Net.Http.HttpRequestMessage]::new([Net.Http.HttpMethod]::Head, $Url)
$headResponse = $headClient.SendAsync($headRequest).GetAwaiter().GetResult()
$null = $headResponse.EnsureSuccessStatusCode()
$total = $headResponse.Content.Headers.ContentLength
$headClient.Dispose()
if (-not $total) { throw 'Server did not return Content-Length.' }

$partRoot = "$Destination.parts"
New-Item -ItemType Directory -Force -Path $partRoot | Out-Null
$chunkSize = [long]$ChunkSizeMb * 1MB
$count = [int][Math]::Ceiling($total / $chunkSize)

for ($batchStart = 0; $batchStart -lt $count; $batchStart += $Parallel) {
    $tasks = @()
    for ($index = $batchStart; $index -lt [Math]::Min($batchStart + $Parallel, $count); $index++) {
        $start = [long]$index * $chunkSize
        $end = [Math]::Min($start + $chunkSize - 1, $total - 1)
        $part = Join-Path $partRoot ("{0:D5}.part" -f $index)
        $expected = $end - $start + 1
        if ((Test-Path -LiteralPath $part) -and (Get-Item -LiteralPath $part).Length -eq $expected) { continue }
        $tasks += [RangeDownloader]::Download($Url, $start, $end, $part)
    }
    if ($tasks.Count) { [Threading.Tasks.Task]::WaitAll([Threading.Tasks.Task[]]$tasks) }
    $done = [Math]::Min($batchStart + $Parallel, $count)
    Write-Host "Downloaded $done / $count chunks"
}

$output = [IO.File]::Open($Destination, [IO.FileMode]::Create, [IO.FileAccess]::Write, [IO.FileShare]::None)
try {
    for ($index = 0; $index -lt $count; $index++) {
        $part = Join-Path $partRoot ("{0:D5}.part" -f $index)
        $input = [IO.File]::OpenRead($part)
        try { $input.CopyTo($output) } finally { $input.Dispose() }
    }
} finally { $output.Dispose() }

if ((Get-Item -LiteralPath $Destination).Length -ne $total) { throw 'Combined download size mismatch.' }
Remove-Item -LiteralPath $partRoot -Recurse -Force
Write-Host "Completed: $Destination ($total bytes)" -ForegroundColor Green
