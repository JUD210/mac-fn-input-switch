# mac-fn-input-switch

마지막 업데이트: 2026-12-10 15:05 +09:00

맥에서 fn(🌐) 키로 한/영을 바꿀 때 생기는 문제를 없애는 설정입니다. 설치하면 **fn을 누르는 순간 바로** 입력 소스가 바뀝니다.

## 해결하는 문제

macOS 기본 설정으로 fn 키를 입력 소스 전환에 쓰면 가끔 이런 일이 생깁니다.

- 화면 가운데에 입력 소스 선택 창이 크게 뜨고, 전환이 제대로 되지 않습니다.
- 다른 언어로 바뀌었다가 0.05초쯤 뒤 원래 언어로 되돌아갑니다. 그래서 전환 전 언어로 입력됩니다.
- 전환이 키를 누르는 순간이 아니라 손을 뗄 때 일어나서 느리게 느껴집니다.

입력 소스 변경을 기록해 보니, fn을 한 번 탭했는데 전환이 두 번 일어나는 경우가 있었습니다. fn 키 자체로 한 번 바뀌고 다른 경로로 한 번 더 바뀌어 원래 언어로 돌아오는 것입니다.

## 동작 방식

| 단계 | 하는 일 |
|---|---|
| Karabiner-Elements | fn을 누르는 순간 F19 키를 한 번만 보냅니다. fn 탭 자체는 macOS에 전달하지 않습니다. |
| macOS 키보드 단축키 | F19를 "입력 메뉴에서 다음 소스 선택"에 연결합니다. |
| macOS fn(🌐) 키 설정 | "동작 안 함"으로 바꿉니다. 혹시 모를 이중 전환을 한 번 더 막습니다. |

macOS가 fn 신호를 받지 않으니 선택 창도 이중 전환도 생기지 않습니다. 전환은 F19가 들어오는 즉시 일어납니다.

어떤 입력기를 쓰든 동작합니다. 예를 들어 macOS 기본 한국어, 구름 입력기, ABC, Unicode Hex Input 모두 됩니다. 입력 소스가 세 개 이상이면 메뉴 순서대로 하나씩 넘어갑니다.

## 알아 둘 점

- **fn+다른 키 조합을 쓸 때도 언어가 함께 바뀝니다.** fn+방향키(Home/End 등), fn+Delete, fn+F키 같은 조합입니다. 조합 자체는 정상 동작하지만, fn을 누르는 순간 이미 전환이 일어나기 때문입니다.
- fn(🌐) 키에 걸린 다른 macOS 기능은 동작하지 않습니다. 예를 들어 fn을 눌러 이모지 창을 여는 기능이 그렇습니다.
- F19 키를 다른 용도로 쓰고 있다면 겹칩니다.
- Karabiner-Elements가 실행 중일 때만 동작합니다. Karabiner는 기본적으로 로그인할 때 자동으로 실행됩니다.
- 규칙은 Karabiner에서 **현재 선택된 프로필**에만 들어갑니다. 프로필을 바꾸면 그 프로필에서 다시 `./install.sh`를 실행하세요.
- fn 키를 키보드 자체에서 처리하는 일부 다른 회사 키보드에서는 동작하지 않습니다. 맥북 내장 키보드와 Apple Magic Keyboard에서 확인했습니다.

## 준비물

- macOS 12(Monterey) 이상
- [Karabiner-Elements](https://karabiner-elements.pqrs.org)

## 설치

### 1. Karabiner-Elements 설치

1. https://karabiner-elements.pqrs.org 에서 내려받아 설치합니다.
2. 처음 실행할 때 나오는 안내에 따라 권한을 허용합니다. 시스템 설정의 "입력 모니터링"과 드라이버(시스템 확장) 허용이 필요합니다.
3. Karabiner-Elements 창이 열리고 설정 화면이 보이면 준비가 끝난 것입니다.

### 2. 설치 스크립트 실행

터미널에서 실행합니다. 스크립트에는 python3, jq 같은 추가 도구가 필요 없습니다.

```bash
git clone https://github.com/JUD210/mac-fn-input-switch.git
```

```bash
cd mac-fn-input-switch && ./install.sh
```

새 맥에서 `git`을 처음 실행하면 "명령어 라인 개발자 도구" 설치 창이 뜰 수 있습니다. 설치하기 싫다면 GitHub 저장소 페이지의 Code → Download ZIP으로 내려받아 압축을 풀고, 그 폴더에서 `./install.sh`를 실행해도 됩니다.

스크립트가 하는 일은 다음과 같습니다.

1. 처음 실행할 때 원래 설정을 `~/Library/Application Support/mac-fn-input-switch/`에 백업합니다.
2. Karabiner에서 현재 선택된 프로필에 fn 규칙을 넣습니다. 다른 규칙은 건드리지 않습니다.
3. "입력 메뉴에서 다음 소스 선택" 단축키를 F19로 켭니다. "이전 입력 소스 선택"도 F19에 걸려 있으면 이중 전환을 막기 위해 끕니다.
4. fn(🌐) 키 동작을 "동작 안 함"으로 바꿉니다.
5. 규칙과 단축키가 실제로 저장됐는지 확인합니다.

여러 번 실행해도 결과는 같습니다.

### 3. 확인

아무 입력 칸에서 fn을 짧게 눌러 한/영이 바로 바뀌는지 확인합니다.

바로 반영되지 않으면 로그아웃했다가 다시 로그인하세요. 시스템 설정의 키보드 화면이 열려 있었다면, 닫았다가 다시 열어야 바뀐 값이 보입니다.

## 되돌리기

저장소 폴더(`mac-fn-input-switch`) 안에서 실행합니다.

```bash
./uninstall.sh
```

되돌리는 내용은 다음과 같습니다.

- Karabiner에서 이 도구가 넣은 규칙만 뺍니다.
- 단축키와 fn(🌐) 키 설정을 설치 전 값으로 돌립니다.
- 백업 폴더를 지웁니다.

## 손으로 설정하기

스크립트를 쓰지 않으려면 아래처럼 설정합니다.

1. Karabiner-Elements → Complex Modifications에 아래 규칙을 추가합니다. 설정 파일 `~/.config/karabiner/karabiner.json`에서 선택된 프로필의 `complex_modifications.rules`에 넣으면 됩니다.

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

   - `repeat: false`: fn을 길게 눌러도 F19가 반복해서 가지 않습니다.
   - `lazy: true`: fn 신호를 다른 키와 함께 눌렸을 때만 보냅니다. 그래서 fn 탭은 macOS에 닿지 않고, fn+키 조합은 계속 동작합니다.

2. 시스템 설정 → 키보드 → 키보드 단축키 → 입력 소스에서 "입력 메뉴에서 다음 소스 선택"을 켭니다. 그 칸을 누른 상태로 fn을 누르면 F19로 지정됩니다(Karabiner가 실행 중이어야 합니다).
3. 시스템 설정 → 키보드에서 "🌐 키를 눌러"를 "동작 안 함"으로 바꿉니다.

## 확인한 환경

- macOS 27.2.1, Karabiner-Elements(DriverKit VirtualHIDDevice 1.8.0)
- 맥북 내장 키보드, Apple Magic Keyboard
- 입력 소스: 구름 입력기 두벌식 + Unicode Hex Input
