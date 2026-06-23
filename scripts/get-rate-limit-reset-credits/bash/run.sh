#!/usr/bin/env bash
set -euo pipefail

auth_path="${HOME}/.codex/auth.json"
api_url="https://chatgpt.com/backend-api/wham/rate-limit-reset-credits"

if [[ ! -f "$auth_path" ]]; then
  echo "Auth file not found: $auth_path" >&2
  exit 1
fi

# This stays dependency-free by extracting the fields directly from auth.json.
token="$(sed -n 's/.*"access_token"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$auth_path" | head -n 1)"
account_id="$(sed -n 's/.*"account_id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$auth_path" | head -n 1)"

if [[ -z "$token" ]]; then
  echo "Missing access_token in $auth_path" >&2
  exit 1
fi

if [[ -z "$account_id" ]]; then
  echo "Missing account_id in $auth_path" >&2
  exit 1
fi

curl -fsSL \
  -H "Authorization: Bearer $token" \
  -H "ChatGPT-Account-ID: $account_id" \
  -H "originator: Codex Desktop" \
  "$api_url"
