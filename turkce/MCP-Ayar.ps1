# Türkçe kurulum yardımcısı • Ufuk Efe Kaya • 21 Aralık 2026
# İstemci yapılandırmasına yazmaz, sunucuyu başlatmaz.
[CmdletBinding()]
param(
    [ValidateSet('json','toml')][string]$Bicim = 'json',
    [switch]$Indir,
    [string]$Zip
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
function Require-File([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        throw "Dosya bulunamadı. README'deki kurulum bölümünü izleyin. $Path"
    }
}
$repo = Split-Path -Parent $PSScriptRoot
$id = 'mitsubishi-gxworks'
$server = [ordered]@{ command = ''; args = @() }

# Sabit sürümü yalnızca istenirse indir. İmza yerine SHA-256 bütünlük denetimi yapılır.
$url = 'https://github.com/Arienax/gxworks-agent/releases/download/v0.6.1/GXWorks-Agent-MCP-windows-x64.zip'
$sha256 = 'f7008fdf88a0ed89a3ba82f7994ec159f8274059b972372650d147ac5cd1fa6f'
$root = Join-Path $PSScriptRoot 'paket-v0.6.1-r2'
$server.command = Join-Path $root 'GXWorks-Agent-MCP/gxworks-agent-mcp.exe'
$server.args = @('--mode','local')
if ($Indir -or $Zip) {
    if ($Indir -and $Zip) { throw 'Yalnızca -Indir veya -Zip kullanın.' }
    if (Test-Path -LiteralPath $root) { throw "Paket klasörü zaten var. Ayar için -Indir ve -Zip olmadan çalıştırın. $root" }
    $temp = Join-Path $PSScriptRoot ('.gecici-' + [guid]::NewGuid().ToString('N'))
    $null = New-Item -ItemType Directory -Path $temp
    try {
        if ($Indir) {
            $Zip = Join-Path $temp 'paket.zip'
            $ProgressPreference = 'SilentlyContinue'
            Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $Zip
        }
        Require-File $Zip
        if ((Get-FileHash -LiteralPath $Zip -Algorithm SHA256).Hash -ne $sha256) {
            throw 'SHA-256 eşleşmedi. Paket açılmadı. Belgede belirtilen orijinal ZIP dosyasını kullanın.'
        }
        $stage = Join-Path $temp 'icerik'
        Expand-Archive -LiteralPath $Zip -DestinationPath $stage
        Require-File (Join-Path $stage 'GXWorks-Agent-MCP/gxworks-agent-mcp.exe')
        [IO.Directory]::Move($stage, $root)
    } finally {
        if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Recurse -Force }
    }
}
Require-File $server.command
if ($Bicim -eq 'json') {
    $servers = [ordered]@{}
    $servers[$id] = $server
    [ordered]@{ mcpServers = $servers } | ConvertTo-Json -Depth 8
} else {
    # Windows yollarını TOML temel dizgisi olarak yaz. Boş argüman dizisi de geçerlidir.
    function Quote-Toml([string]$Text) {
        return '"' + $Text.Replace('\','\\').Replace('"','\"') + '"'
    }
    "[mcp_servers.$id]"
    'command = ' + (Quote-Toml $server.command)
    $values = @($server.args | ForEach-Object { Quote-Toml $_ })
    'args = [' + ($values -join ', ') + ']'
    if ($server.Contains('env')) {
        "[mcp_servers.$id.env]"
        foreach ($item in $server.env.GetEnumerator()) { $item.Key + ' = ' + (Quote-Toml $item.Value) }
    }
}
