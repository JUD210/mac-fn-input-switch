// Karabiner-Elements 설정(karabiner.json)에 fn 규칙을 넣거나 빼는 도우미
// macOS 기본 osascript(JavaScript for Automation)만으로 동작한다.
//
// 사용법: osascript -l JavaScript lib/karabiner-rule.js <add|remove|check> <karabiner.json 경로>

ObjC.import('Foundation');

const RULE_DESCRIPTION = 'fn press -> F19 instantly (mac-fn-input-switch)';
const RULE = {
  description: RULE_DESCRIPTION,
  manipulators: [{
    type: 'basic',
    from: { apple_vendor_top_case_key_code: 'keyboard_fn', modifiers: { optional: ['any'] } },
    to: [
      // fn을 누르는 순간 F19를 한 번만 보낸다 (길게 눌러도 반복하지 않음)
      { key_code: 'f19', repeat: false },
      // fn 신호는 다른 키와 같이 눌렸을 때만 보낸다 (fn 탭이 macOS에 닿지 않게)
      { apple_vendor_top_case_key_code: 'keyboard_fn', lazy: true }
    ]
  }]
};

function readText(path) {
  const s = $.NSString.stringWithContentsOfFileEncodingError(path, $.NSUTF8StringEncoding, $());
  if (s.isNil()) throw new Error('파일을 읽을 수 없습니다: ' + path);
  return s.js;
}

function writeText(path, text) {
  const ok = $(text).writeToFileAtomicallyEncodingError(path, true, $.NSUTF8StringEncoding, $());
  if (!ok) throw new Error('파일을 쓸 수 없습니다: ' + path);
}

function selectedProfile(config) {
  if (!config.profiles || config.profiles.length === 0) throw new Error('Karabiner 프로필이 없습니다.');
  return config.profiles.find(p => p.selected) || config.profiles[0];
}

function run(argv) {
  const [command, rawPath] = argv;
  // dotfiles 관리 등으로 심볼릭 링크인 경우 링크가 아니라 실제 파일을 고친다
  const path = $(rawPath).stringByResolvingSymlinksInPath.js;
  const config = JSON.parse(readText(path));

  if (command === 'check') {
    const profile = selectedProfile(config);
    const rules = (profile.complex_modifications && profile.complex_modifications.rules) || [];
    return rules.some(r => r.description === RULE_DESCRIPTION) ? 'installed' : 'missing';
  }

  if (command === 'add') {
    const profile = selectedProfile(config);
    profile.complex_modifications = profile.complex_modifications || {};
    const rules = (profile.complex_modifications.rules || []).filter(r => r.description !== RULE_DESCRIPTION);
    rules.push(RULE);
    profile.complex_modifications.rules = rules;
    writeText(path, JSON.stringify(config, null, 4) + '\n');
    return 'Karabiner 프로필 "' + profile.name + '"에 fn 규칙을 넣었습니다.';
  }

  if (command === 'remove') {
    let removed = 0;
    for (const profile of config.profiles || []) {
      const cm = profile.complex_modifications;
      if (!cm || !cm.rules) continue;
      const before = cm.rules.length;
      cm.rules = cm.rules.filter(r => r.description !== RULE_DESCRIPTION);
      removed += before - cm.rules.length;
    }
    writeText(path, JSON.stringify(config, null, 4) + '\n');
    return 'Karabiner에서 fn 규칙 ' + removed + '개를 뺐습니다.';
  }

  throw new Error('알 수 없는 명령: ' + command);
}
