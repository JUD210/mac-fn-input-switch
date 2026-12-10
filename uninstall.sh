#!/bin/bash
# install.sh가 바꾼 설정을 설치 전 상태로 되돌린다.
set -euo pipefail
source "$(cd "$(dirname "$0")" && pwd)/lib/common.sh"

require_supported_macos

[[ -d "$STATE_DIR" ]] || fail "설치 백업이 없습니다($STATE_DIR). install.sh로 설치한 적이 없거나 이미 되돌렸습니다."

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

# 1. Karabiner: 이 도구가 넣은 규칙만 뺀다 (다른 규칙과 설정은 그대로)
if [[ -f "$KARABINER_JSON" ]]; then
  out="$(karabiner_rule remove)"   # 실패하면 백업을 지우기 전에 여기서 멈춘다
  say "$out"
fi

# 2. macOS 단축키 60, 61을 설치 전 값으로
export_hotkeys "$tmp/hotkeys.plist"
for id in 60 61; do
  saved="$(cat "$STATE_DIR/hotkey-$id.json")"
  if [[ "$saved" == "null" ]]; then
    plutil -remove "AppleSymbolicHotKeys.$id" "$tmp/hotkeys.plist" 2>/dev/null || true
  else
    plutil -replace "AppleSymbolicHotKeys.$id" -json "$saved" "$tmp/hotkeys.plist"
  fi
done
import_hotkeys "$tmp/hotkeys.plist"
say "입력 소스 단축키를 설치 전 값으로 되돌렸습니다."

# 3. fn(🌐) 키 동작을 설치 전 값으로
if [[ "$SKIP_SYSTEM" != "1" ]]; then
  fn_usage="$(cat "$STATE_DIR/fn-usage.txt")"
  if [[ "$fn_usage" == "none" ]]; then
    defaults delete com.apple.HIToolbox AppleFnUsageType 2>/dev/null || true
  else
    defaults write com.apple.HIToolbox AppleFnUsageType -int "$fn_usage"
  fi
  say "fn(🌐) 키 동작을 설치 전 값으로 되돌렸습니다."
fi
apply_system_settings

rm -rf "$STATE_DIR"
say ""
say "되돌리기를 마쳤습니다. 바로 반영되지 않으면 로그아웃 후 다시 로그인하세요."
