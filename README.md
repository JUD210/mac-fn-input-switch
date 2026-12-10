# 맥 fn 키 한/영 전환 바로잡기

마지막 업데이트: 2026-12-11 08:53 +09:00

fn(🌐) 키로 한/영을 바꿀 때 가운데에 회색 창이 뜨거나, 안 바뀌거나, 늦게 바뀌는 문제를 고칩니다. 설치하면 fn을 누르는 순간 바로 바뀝니다.

## 설치

1. [Karabiner-Elements](https://karabiner-elements.pqrs.org)를 내려받아 설치하고, 앱을 열어 뜨는 허용 창을 모두 허용합니다.
2. `command` + `스페이스` → **터미널** 입력 → `return`으로 터미널을 엽니다.
3. 아래 한 줄을 복사해 붙여 넣고 `return`을 누릅니다. **"설치를 마쳤습니다"** 가 나오면 끝입니다.

```bash
cd ~ && curl -fsSL https://github.com/JUD210/mac-fn-input-switch/archive/refs/heads/main.zip -o fn-switch.zip && unzip -oq fn-switch.zip && rm fn-switch.zip && bash mac-fn-input-switch-main/install.sh
```

바로 안 바뀌면 로그아웃했다가 다시 로그인하세요.

## 알아 둘 점

- Karabiner-Elements를 지우면 원래 증상이 돌아옵니다.
- fn+다른 키를 누를 때도 한/영이 같이 바뀝니다.
- fn으로 이모지 창을 여는 기능은 꺼집니다. 이모지는 `control` + `command` + `스페이스`로 여세요.

## 되돌리기

터미널에 붙여 넣고 `return`을 누릅니다.

```bash
bash ~/mac-fn-input-switch-main/uninstall.sh
```

## 오류가 나오면

| 나온 글자 | 할 일 |
|---|---|
| "Karabiner-Elements가 없습니다" | Karabiner-Elements를 먼저 설치하세요. |
| "Karabiner 설정 파일이 없습니다" | Karabiner-Elements 앱을 열어 허용을 끝낸 뒤 다시 실행하세요. |
| "macOS 12(Monterey) 이상이 필요합니다" | 이 맥에서는 쓸 수 없습니다. |

<details>
<summary>개발자용</summary>

바꾸는 설정은 세 가지이고, 원래 값은 `~/Library/Application Support/mac-fn-input-switch/`에 백업했다가 `uninstall.sh`로 되돌립니다.

- Karabiner 현재 프로필에 아래 규칙 추가 (fn 누름 → F19 한 번, fn 단독 탭은 macOS에 전달 안 함)
- 키보드 단축키 "입력 메뉴에서 다음 소스 선택"을 F19로 켜기
- 키보드 설정 "🌐 키를 눌러"를 "동작 안 함"으로

```json
{
  "description": "fn press -> F19 instantly (mac-fn-input-switch)",
  "manipulators": [{
    "type": "basic",
    "from": { "apple_vendor_top_case_key_code": "keyboard_fn", "modifiers": { "optional": ["any"] } },
    "to": [
      { "key_code": "f19", "repeat": false },
      { "apple_vendor_top_case_key_code": "keyboard_fn", "lazy": true }
    ]
  }]
}
```

</details>
