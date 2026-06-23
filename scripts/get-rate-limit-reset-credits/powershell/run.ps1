$ErrorActionPreference = "Stop"

$authPath = Join-Path $HOME ".codex/auth.json"
$apiUrl = "https://chatgpt.com/backend-api/wham/rate-limit-reset-credits"

if (-not (Test-Path -LiteralPath $authPath)) {
    throw "Auth file not found: $authPath"
}

$auth = Get-Content -LiteralPath $authPath -Raw | ConvertFrom-Json
$token = $auth.tokens.access_token
$accountId = $auth.tokens.account_id

if (-not $token) {
    throw "Missing access_token in $authPath"
}

if (-not $accountId) {
    throw "Missing account_id in $authPath"
}

$headers = @{
    Authorization        = "Bearer $token"
    "ChatGPT-Account-ID" = $accountId
    originator           = "Codex Desktop"
}

Invoke-WebRequest -Uri $apiUrl -Headers $headers | Select-Object -ExpandProperty Content
