# 우리집 퀘스트 탐험대

아이들이 할 일을 체크해 별을 모으고, 몬스터를 키우고, 별을 보상 쿠폰으로 바꾸는 가정용 웹앱입니다.

- `index.html` 하나로 동작하며 빌드가 필요 없습니다.
- 크롬에서 여세요. USB·시리얼 인쇄기와 캠은 부모 모드의 **장비 시험**에서 연결합니다.
- 별과 쿠폰 기록은 사용하는 기기의 브라우저에 저장됩니다. 기기 연동을 켜면 온라인(Supabase)에도 저장되어 POS기, 휴대폰, PC가 같은 기록을 씁니다.
- 백업 파일(`퀘스트가게-날짜.json`)에는 아이 이름과 기록이 들어 있으니 이 저장소에 올리지 마세요.

## 배포

저장소의 **Settings → Pages**에서 Source를 **Deploy from a branch**, Branch를 **main / (root)**로 저장합니다.

## 기기 연동

1. [Supabase](https://supabase.com/dashboard)에서 프로젝트를 만듭니다.
2. **SQL Editor**에 `schema.sql` 전체를 붙여 넣고 **Run**을 누릅니다.
3. **Authentication → Users → Add user**에서 가족 계정(이메일, 비밀번호)을 하나 만듭니다. **Auto Confirm User**를 켭니다.
4. **Authentication** 설정에서 새 사용자 가입을 끕니다.
5. 프로젝트 URL과 **publishable** 키(`sb_publishable_...`)를 `index.html`의 `const SB={url:'',key:''}`에 넣고 배포합니다.
6. 기록이 있는 POS기에서 먼저 **관리자 → 설정 → 기기 연동 → 로그인 → 이 기기로 시작**을 누릅니다.
7. 다른 기기에서 로그인하고 **온라인 기록 받기**를 누릅니다.

- `sb_secret_...` 키, `service_role` 키, 가족 계정 비밀번호는 이 저장소에 올리지 마세요.
- 같은 항목을 두 기기에서 동시에 바꾸면 온라인에 나중에 도착한 쪽이 남습니다.
- 인쇄기 설정은 연동되지 않습니다. 인쇄는 인쇄기가 연결된 기기에서만 됩니다.
