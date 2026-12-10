# 맥 fn 키 한/영 전환 바로잡기

마지막 업데이트: 2026-12-10 17:02 +09:00

맥에서 fn(🌐) 키로 한/영을 바꿀 때 이런 일이 있었다면 이 설정으로 고칠 수 있습니다.

- 화면 가운데에 회색 글자 창이 크게 뜨고 한/영이 안 바뀐다.
- 분명 바꿨는데 원래 언어로 입력된다.
- 키를 누르고 나서 한 박자 늦게 바뀐다.

설치하면 **fn을 누르는 순간 바로** 한/영이 바뀝니다. 아래 순서대로 따라 하면 10분 정도 걸립니다.

## 1단계: Karabiner-Elements 설치

Karabiner-Elements는 키보드 설정을 바꿔 주는 무료 앱입니다.

1. https://karabiner-elements.pqrs.org 에 들어가 **Download** 버튼을 눌러 내려받습니다.
2. 내려받은 파일을 열고 안내대로 설치합니다.
3. 설치가 끝나면 Karabiner-Elements 앱을 엽니다.
4. 허용해 달라는 창이 여러 번 뜹니다. 화면 안내대로 **시스템 설정**에서 모두 허용해 주세요. ("입력 모니터링" 켜기, "시스템 확장 허용" 등)
5. Karabiner-Elements 설정 창이 보이면 끝입니다. 창은 닫아도 됩니다.

## 2단계: 설정 한 번에 적용하기

1. 키보드에서 `command` + `스페이스`를 누르고 **터미널**이라고 입력한 뒤 `return`을 누릅니다. 글자만 있는 창이 열립니다.
2. 아래 회색 상자 안의 내용을 통째로 복사합니다. (상자 오른쪽 위 복사 버튼을 눌러도 됩니다.)

```bash
cd ~ && curl -fsSL https://github.com/JUD210/mac-fn-input-switch/archive/refs/heads/main.zip -o fn-switch.zip && unzip -oq fn-switch.zip && rm fn-switch.zip && bash mac-fn-input-switch-main/install.sh
```

3. 터미널 창에 붙여 넣고(`command` + `V`) `return`을 누릅니다.
4. 마지막에 **"설치를 마쳤습니다"** 라는 글자가 나오면 성공입니다. 터미널은 닫아도 됩니다.

## 3단계: 확인

메모장이나 아무 입력 칸에서 fn을 짧게 눌러 보세요. 누르자마자 한/영이 바뀌면 끝입니다.

바로 안 바뀌면 화면 왼쪽 위 사과 메뉴 → **로그아웃**을 한 뒤 다시 로그인해 보세요.

## 이것만 알아 두세요

- **Karabiner-Elements는 지우지 마세요.** 지우면 원래 증상이 돌아옵니다. 맥을 켜면 알아서 실행되니 따로 켤 필요는 없습니다.
- fn과 다른 키를 같이 누를 때(fn+방향키, fn+delete 등)도 한/영이 함께 바뀝니다. 그 키 조합 자체는 정상 동작합니다.
- fn을 눌러 이모지 창을 여는 기능은 더 이상 동작하지 않습니다. 이모지는 `control` + `command` + `스페이스`로 열 수 있습니다.
- 맥북 키보드와 애플 정품 키보드에서 확인했습니다. 다른 회사 키보드에서는 안 될 수 있습니다.

## 원래대로 되돌리기

1단계의 방법으로 터미널을 열고, 아래 내용을 복사해 붙여 넣은 뒤 `return`을 누릅니다.

```bash
bash ~/mac-fn-input-switch-main/uninstall.sh
```

**"되돌리기를 마쳤습니다"** 가 나오면 성공입니다. 그다음 `mac-fn-input-switch-main` 폴더(홈 폴더에 있음)와 Karabiner-Elements 앱은 지워도 됩니다.

## 문제가 생겼을 때

| 화면에 나온 글자 | 할 일 |
|---|---|
| "Karabiner-Elements가 없습니다" | 1단계를 먼저 하세요. |
| "Karabiner 설정 파일이 없습니다" | Karabiner-Elements 앱을 한 번 열어 허용을 모두 끝낸 뒤, 2단계를 다시 하세요. |
| "macOS 12(Monterey) 이상이 필요합니다" | 맥 운영체제가 너무 오래돼서 쓸 수 없습니다. |
| 되돌릴 때 "설치 백업이 없습니다" | 이미 되돌렸거나 설치한 적이 없는 상태입니다. 더 할 일은 없습니다. |
| fn을 눌러도 아무 반응이 없음 | 로그아웃 후 다시 로그인해 보세요. 그래도 안 되면 Karabiner-Elements 앱을 열어 허용이 빠진 곳이 없는지 확인하세요. |

2단계는 여러 번 해도 괜찮습니다. 잘 안 되면 다시 해 보세요.

<details>
<summary>개발자용 정보 (몰라도 됩니다)</summary>

### 무엇을 바꾸나

| 대상 | 바꾸는 내용 |
|---|---|
| Karabiner-Elements | 현재 선택된 프로필에 규칙 하나를 넣습니다. fn을 누르는 순간 F19를 한 번 보내고, fn 단독 탭은 macOS에 전달하지 않습니다. 다른 규칙은 건드리지 않습니다. |
| 키보드 단축키 | "입력 메뉴에서 다음 소스 선택"을 F19로 켭니다. "이전 입력 소스 선택"이 F19에 걸려 있으면 끕니다. |
| fn(🌐) 키 설정 | "동작 안 함"으로 바꿉니다. |

처음 설치할 때 원래 값을 `~/Library/Application Support/mac-fn-input-switch/`에 백업하고, `uninstall.sh`가 그 값으로 되돌립니다. 원인은 fn 한 번에 입력 소스 전환이 두 번 일어나는 것(fn 자체 동작 + 다른 경로)이었고, fn 신호를 macOS에 보내지 않는 방식으로 막았습니다. Karabiner에서 프로필을 바꾸면 `install.sh`를 다시 실행하세요. F19를 다른 용도로 쓰고 있다면 겹칩니다.

git이 있다면 이렇게 설치해도 됩니다.

```bash
git clone https://github.com/JUD210/mac-fn-input-switch.git && cd mac-fn-input-switch && ./install.sh
```

### 손으로 설정하기

1. Karabiner-Elements → Complex Modifications에 아래 규칙을 넣습니다(`~/.config/karabiner/karabiner.json`의 선택된 프로필 `complex_modifications.rules`).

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

2. 시스템 설정 → 키보드 → 키보드 단축키 → 입력 소스에서 "입력 메뉴에서 다음 소스 선택"을 켜고, 그 칸을 누른 상태로 fn을 눌러 F19로 지정합니다(Karabiner 실행 중).
3. 시스템 설정 → 키보드에서 "🌐 키를 눌러"를 "동작 안 함"으로 바꿉니다.

### 확인한 환경

- macOS 27.2.1, Karabiner-Elements(DriverKit VirtualHIDDevice 1.8.0)
- 맥북 내장 키보드, Apple Magic Keyboard
- 입력 소스: 구름 입력기 두벌식 + Unicode Hex Input (macOS 기본 한국어 입력기 등 다른 입력기도 같은 방식으로 동작합니다)

</details>
