<#
.SYNOPSIS
  Probe the local WADesk MCP server on Windows.

.DESCRIPTION
  Checks whether WADesk is installed, running, and whether its MCP endpoint is
  reachable and authenticated. Discovers listening ports, falls back to common
  ports, prints a NEXT hint and exits with a status code.

  ASCII-only on purpose: Windows PowerShell may decode UTF-8 files as ANSI.

.PARAMETER Port
  Force a specific MCP port. When omitted, discovered and common ports are probed.

.PARAMETER Token
  WADesk Bearer token (wad-...). Defaults to $env:WADESK_MCP_TOKEN.

.PARAMETER TimeoutSec
  Per-request timeout in seconds. Default 2.

.PARAMETER Json
  Print a single JSON line instead of the human-readable report.

.EXAMPLE
  powershell -NoProfile -ExecutionPolicy Bypass -File .\check_wadesk_mcp.ps1
#>
param(
    [int]$Port = 0,
    [string]$Token = $env:WADESK_MCP_TOKEN,
    [int]$TimeoutSec = 2,
    [switch]$Json
)

$ErrorActionPreference = 'SilentlyContinue'

function Test-TcpPort {
    param([int]$P, [int]$Timeout)
    $client = New-Object System.Net.Sockets.TcpClient
    try {
        $iar = $client.BeginConnect('127.0.0.1', $P, $null, $null)
        if (-not $iar.AsyncWaitHandle.WaitOne($Timeout * 1000)) { return $false }
        $client.EndConnect($iar)
        return $true
    } catch {
        return $false
    } finally {
        $client.Close()
    }
}

function Invoke-McpProbe {
    param([int]$P, [string]$Token, [int]$Timeout)
    $body = '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"wadesk-skill-check","version":"1.0.0"}}}'
    $headers = @{ 'Accept' = 'application/json, text/event-stream' }
    if ($Token) { $headers['Authorization'] = "Bearer $Token" }
    try {
        $resp = Invoke-WebRequest -Uri "http://127.0.0.1:$P/mcp" -Method Post -Body $body `
            -ContentType 'application/json' -Headers $headers -TimeoutSec $Timeout -UseBasicParsing
        return @{ Code = [int]$resp.StatusCode; Body = [string]$resp.Content }
    } catch {
        $status = 0
        if ($_.Exception.Response) {
            try { $status = [int]$_.Exception.Response.StatusCode } catch { $status = 0 }
        }
        return @{ Code = $status; Body = '' }
    }
}

# --- install / running detection -------------------------------------------
$candidates = @(
    "$env:LOCALAPPDATA\Programs\WADesk\WADesk.exe",
    "$env:ProgramFiles\WADesk\WADesk.exe",
    "${env:ProgramFiles(x86)}\WADesk\WADesk.exe"
)
$installed = 'no'
foreach ($path in $candidates) {
    if ($path -and (Test-Path $path)) { $installed = 'yes'; break }
}
if ($installed -eq 'no' -and (Get-Command wadesk -ErrorAction SilentlyContinue)) {
    $installed = 'yes'
}

$procs = Get-Process -Name WADesk -ErrorAction SilentlyContinue
$running = if ($procs) { 'yes' } else { 'no' }

# --- port list: discovered + common ----------------------------------------
$ports = New-Object System.Collections.Generic.List[int]
if ($Port -gt 0) {
    $ports.Add($Port)
} else {
    foreach ($proc in $procs) {
        $conns = Get-NetTCPConnection -OwningProcess $proc.Id -State Listen -ErrorAction SilentlyContinue
        foreach ($c in $conns) {
            if ($c.LocalAddress -eq '127.0.0.1' -or $c.LocalAddress -eq '::1') {
                if (-not $ports.Contains([int]$c.LocalPort)) { $ports.Add([int]$c.LocalPort) }
            }
        }
    }
    foreach ($p in @(8080, 65380, 8081, 8082, 8083, 8084, 8085)) {
        if (-not $ports.Contains($p)) { $ports.Add($p) }
    }
}

# --- probing ----------------------------------------------------------------
$reachable = 'no'
$auth = 'untested'
$foundPort = $null

foreach ($p in $ports) {
    if (-not (Test-TcpPort -P $p -Timeout $TimeoutSec)) { continue }
    $probe = Invoke-McpProbe -P $p -Token $Token -Timeout $TimeoutSec
    switch ($probe.Code) {
        200 {
            if ($probe.Body -match '"result"' -or $probe.Body -match '"serverInfo"') {
                $reachable = 'yes'; $auth = 'ok'; $foundPort = $p
            } else {
                continue
            }
        }
        400 { $reachable = 'yes'; $auth = 'untested'; $foundPort = $p }
        405 { $reachable = 'yes'; $auth = 'untested'; $foundPort = $p }
        406 { $reachable = 'yes'; $auth = 'untested'; $foundPort = $p }
        401 { $reachable = 'yes'; $foundPort = $p; if ($Token) { $auth = 'failed' } else { $auth = 'required' } }
        403 { $reachable = 'yes'; $foundPort = $p; if ($Token) { $auth = 'failed' } else { $auth = 'required' } }
        default { continue }
    }
    break
}

# --- verdict ----------------------------------------------------------------
if ($reachable -eq 'yes' -and $auth -eq 'ok') {
    $code = 0; $hint = 'MCP is healthy. If the client still shows no tools, re-add the connector and start a new task.'
} elseif ($reachable -eq 'yes' -and $auth -eq 'failed') {
    $code = 13; $hint = 'Port is open but the token was rejected. Re-copy the WADesk token.'
} elseif ($reachable -eq 'yes' -and $auth -eq 'required') {
    $code = 13; $hint = 'Port is open but requires a token. Copy the token from WADesk settings.'
} elseif ($reachable -eq 'yes') {
    $code = 12; $hint = 'Something is listening but it did not answer as an MCP endpoint. Check the MCP service and port.'
} elseif ($running -eq 'yes') {
    $code = 12; $hint = 'WADesk is running but the MCP port is unreachable. Enable MCP in Settings and copy the current address.'
} elseif ($installed -eq 'yes') {
    $code = 11; $hint = 'WADesk is installed but not running. Open it and log in to WhatsApp.'
} elseif ($installed -eq 'no') {
    $code = 10; $hint = 'WADesk is not installed. Download it from https://wadesk.io/cn/download'
} else {
    $code = 20; $hint = 'Could not determine WADesk state in this environment. Ask the user to confirm installation and MCP status.'
}

if ($Json) {
    $portJson = if ($foundPort) { $foundPort } else { 'null' }
    '{"installed":"{0}","running":"{1}","reachable":"{2}","port":{3},"auth":"{4}","exit":{5}}' -f `
        $installed, $running, $reachable, $portJson, $auth, $code
} else {
    Write-Output 'WADesk MCP check'
    Write-Output '  platform:  windows'
    Write-Output ("  installed: {0}" -f $installed)
    Write-Output ("  running:   {0}" -f $running)
    Write-Output ("  reachable: {0}" -f $reachable)
    Write-Output ("  port:      {0}" -f $(if ($foundPort) { $foundPort } else { 'n/a' }))
    Write-Output ("  auth:      {0}" -f $auth)
    Write-Output ("NEXT: {0}" -f $hint)
}

exit $code
