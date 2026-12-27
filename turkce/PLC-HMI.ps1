# Ufuk Efe Kaya • İki yerel MCP sunucusu. İstemci ayarlarına yazmaz.
[CmdletBinding()]
param(
    [switch]$Kur,
    [ValidateSet('json','toml')][string]$Bicim = 'json',
    [string]$Zip
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$gxScript = Join-Path $PSScriptRoot 'MCP-Ayar.ps1'
$gxFolder = Join-Path $PSScriptRoot 'paket-v0.6.1-r2'
$gt = Join-Path $PSScriptRoot 'gt3-mcp'
$hmi = Join-Path $gt '.venv/Scripts/gt3-mcp.exe'
$worker = Join-Path $gt '.venv32/Scripts/python.exe'
if ($Zip -and -not $Kur) { throw 'Yerel ZIP için -Kur -Zip <dosya> kullanın.' }
if ($Kur) {
    if ([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT) {
        throw 'Kurulum Windows 10/11 x64 gerektirir.'
    }
    if ($gt.Contains("'")) { throw "Depoyu kısa ve tek tırnak içermeyen bir yola çıkarın." }
    $app = 'C:\Program Files (x86)\MELSOFT\GTD3_2000\App'
    foreach ($name in @('GTD3_2000.exe','zipmgr.dll')) {
        if (-not (Test-Path -LiteralPath (Join-Path $app $name) -PathType Leaf)) {
            throw "GT Designer3 (GOT2000) kurulumu kontrol edilmeli. Eksik dosya $app\$name"
        }
    }
    if (-not (Get-Command uv -CommandType Application -ErrorAction SilentlyContinue)) {
        throw 'Önce uv kurun. PowerShell içinde winget install --id astral-sh.uv -e çalıştırın ve terminali yeniden açın.'
    }
    if (-not (Test-Path -LiteralPath $gxFolder)) {
        if ($Zip) { & $gxScript -Zip $Zip | Out-Null }
        else { & $gxScript -Indir | Out-Null }
    } elseif ($Zip) {
        throw 'GX paketi zaten kurulu. Yeni ZIP için temiz bir klasör kullanın.'
    }
    & powershell.exe -NoProfile -NonInteractive -File (Join-Path $gt 'install.ps1') -NoRegister | Out-Host
    if ($LASTEXITCODE -ne 0) { throw 'GOT2000 kurulumu veya öz sınama başarısız.' }
}
$gx = (& $gxScript -Bicim json | Out-String | ConvertFrom-Json).mcpServers.'mitsubishi-gxworks'
foreach ($file in @($hmi,$worker)) {
    if (-not (Test-Path -LiteralPath $file -PathType Leaf)) { throw "Önce PLC-HMI.ps1 -Kur çalıştırın. Eksik dosya $file" }
}
if ($Bicim -eq 'json') {
    [ordered]@{ mcpServers = [ordered]@{
        'mitsubishi-gxworks' = $gx
        'mitsubishi-got' = [ordered]@{command = $hmi; args = @()}
    }} | ConvertTo-Json -Depth 8
} else {
    & $gxScript -Bicim toml
    ''
    '[mcp_servers.mitsubishi-got]'
    'command = "' + $hmi.Replace('\','\\').Replace('"','\"') + '"'
    'args = []'
}
