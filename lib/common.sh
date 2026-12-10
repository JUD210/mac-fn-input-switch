# install.sh, uninstall.sh가 함께 쓰는 설정과 함수
# 환경 변수는 테스트용이다. 평소에는 아무것도 지정하지 않고 실행한다.

HOTKEY_DOMAIN="${FNSWITCH_HOTKEY_DOMAIN:-com.apple.symbolichotkeys}"
KARABINER_JSON="${FNSWITCH_KARABINER_JSON:-$HOME/.config/karabiner/karabiner.json}"
STATE_DIR="${FNSWITCH_STATE_DIR:-$HOME/Library/Application Support/mac-fn-input-switch}"
SKIP_SYSTEM="${FNSWITCH_SKIP_SYSTEM:-0}"

LIB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ACTIVATE_SETTINGS="/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings"

# "입력 메뉴에서 다음 소스 선택"(61)을 F19(키 코드 80, 기능 키 플래그 0x800000)로 켠 값
F19_HOTKEY_JSON='{"enabled":true,"value":{"parameters":[65535,80,8388608],"type":"standard"}}'

say() { printf '%s\n' "$*"; }
fail() { printf '오류: %s\n' "$*" >&2; exit 1; }

karabiner_rule() {
  osascript -l JavaScript "$LIB_DIR/karabiner-rule.js" "$1" "$KARABINER_JSON"
}

# plutil의 -json, -dictionary 옵션이 있는 macOS 12(Monterey) 이상만 지원한다
require_supported_macos() {
  [[ "$(uname)" == "Darwin" ]] || fail "macOS에서만 실행할 수 있습니다."
  local major
  major="$(sw_vers -productVersion | cut -d. -f1)"
  (( major >= 12 )) || fail "macOS 12(Monterey) 이상이 필요합니다. 현재: $(sw_vers -productVersion)"
}

# 단축키 항목이 설정에 있는지 (없으면 macOS 기본값을 쓰는 상태)
hotkey_exists() {
  plutil -extract "AppleSymbolicHotKeys.$1" xml1 -o /dev/null "$2" >/dev/null 2>&1
}

# 단축키 설정을 임시 파일로 내보낸다. 도메인이 아직 없으면 빈 설정을 만든다.
export_hotkeys() {
  local file="$1"
  if ! defaults export "$HOTKEY_DOMAIN" "$file" 2>/dev/null; then
    printf '<?xml version="1.0" encoding="UTF-8"?>\n<plist version="1.0"><dict/></plist>\n' > "$file"
  fi
  if ! plutil -extract AppleSymbolicHotKeys xml1 -o /dev/null "$file" >/dev/null 2>&1; then
    plutil -insert AppleSymbolicHotKeys -dictionary "$file"
  fi
}

import_hotkeys() {
  defaults import "$HOTKEY_DOMAIN" "$1"
}

hotkey_key_code() {
  plutil -extract "AppleSymbolicHotKeys.$1.value.parameters.1" raw "$2" 2>/dev/null || true
}

apply_system_settings() {
  if [[ "$SKIP_SYSTEM" == "1" ]]; then return; fi
  if [[ -x "$ACTIVATE_SETTINGS" ]]; then "$ACTIVATE_SETTINGS" -u || true; fi
}
