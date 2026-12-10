#!/bin/bash
# fn 키를 누르는 순간 입력 소스(한/영)가 바뀌도록 설정한다.
# 여러 번 실행해도 결과는 같다. 되돌리려면 ./uninstall.sh 를 실행한다.
set -euo pipefail
source "$(cd "$(dirname "$0")" && pwd)/lib/common.sh"

require_supported_macos
if [[ -z "${FNSWITCH_KARABINER_JSON:-}" && ! -d "/Applications/Karabiner-Elements.app" ]]; then
  fail "Karabiner-Elements가 없습니다. https://karabiner-elements.pqrs.org 에서 설치한 뒤 다시 실행하세요."
fi
[[ -f "$KARABINER_JSON" ]] || fail "Karabiner 설정 파일이 없습니다($KARABINER_JSON). Karabiner-Elements를 한 번 실행해 권한 설정을 끝낸 뒤 다시 실행하세요."

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export_hotkeys "$tmp/hotkeys.plist"

# 1. 처음 설치할 때만 원래 값을 백업한다 (다시 실행해도 덮어쓰지 않음)
if [[ ! -d "$STATE_DIR" ]]; then
  mkdir -p "$tmp/state"
  for id in 60 61; do
    if hotkey_exists "$id" "$tmp/hotkeys.plist"; then
      plutil -extract "AppleSymbolicHotKeys.$id" json -o "$tmp/state/hotkey-$id.json" "$tmp/hotkeys.plist"
    else
      printf 'null\n' > "$tmp/state/hotkey-$id.json"   # 원래 값 없음 = macOS 기본값 사용 중
    fi
  done
  defaults read com.apple.HIToolbox AppleFnUsageType > "$tmp/state/fn-usage.txt" 2>/dev/null \
    || printf 'none\n' > "$tmp/state/fn-usage.txt"
  mkdir -p "$(dirname "$STATE_DIR")"
  mv "$tmp/state" "$STATE_DIR"
  say "원래 설정을 백업했습니다: $STATE_DIR"
else
  say "이전 설치 백업이 있어서 그대로 둡니다: $STATE_DIR"
fi

# 2. Karabiner: fn 누름 -> 즉시 F19 (fn 탭은 macOS에 전달하지 않음)
#    실패하면 여기서 멈추도록 결과를 변수로 받는다
out="$(karabiner_rule add)"
say "$out"

# 3. macOS 단축키: F19 = "입력 메뉴에서 다음 소스 선택"
plutil -replace AppleSymbolicHotKeys.61 -json "$F19_HOTKEY_JSON" "$tmp/hotkeys.plist"
if [[ "$(hotkey_key_code 60 "$tmp/hotkeys.plist")" == "80" ]]; then
  # "이전 입력 소스 선택"도 F19에 걸려 있으면 한 번에 두 번 바뀌므로 끈다
  plutil -replace AppleSymbolicHotKeys.60.enabled -bool NO "$tmp/hotkeys.plist"
fi
import_hotkeys "$tmp/hotkeys.plist"
say '"입력 메뉴에서 다음 소스 선택" 단축키를 F19로 켰습니다.'

# 4. fn(🌐) 키 자체의 macOS 동작은 "동작 안 함"으로
if [[ "$SKIP_SYSTEM" != "1" ]]; then
  defaults write com.apple.HIToolbox AppleFnUsageType -int 0
  say 'fn(🌐) 키 동작을 "동작 안 함"으로 바꿨습니다.'
fi
apply_system_settings

# 5. 확인
check="$(karabiner_rule check)"
[[ "$check" == "installed" ]] || fail "Karabiner 규칙이 들어가지 않았습니다."
export_hotkeys "$tmp/check.plist"
[[ "$(hotkey_key_code 61 "$tmp/check.plist")" == "80" ]] || fail "F19 단축키가 저장되지 않았습니다."

say ""
say "설치를 마쳤습니다. 아무 입력 칸에서 fn을 눌러 한/영이 바로 바뀌는지 확인하세요."
say "바로 반영되지 않으면 로그아웃 후 다시 로그인하세요."
