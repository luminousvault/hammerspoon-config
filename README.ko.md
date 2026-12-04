# Hammerspoon 설정

[![License](https://img.shields.io/github/license/luminousvault/hammerspoon-config)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-macOS-000000?logo=apple&logoColor=white)](https://www.hammerspoon.org/)
[![Lua](https://img.shields.io/badge/Lua-5.4-2C2D72?logo=lua&logoColor=white)](https://www.lua.org/)

[English](README.md) | **한국어**

macOS 자동화 도구 [Hammerspoon](https://www.hammerspoon.org/) 개인 설정.

## 기능

| 모듈 | 설명 |
|------|------|
| [`modules/input_source.lua`](modules/input_source.lua) | **오른쪽 커맨드 키 단독 탭으로 한/영 전환.** 다른 키와 조합하면 일반 커맨드 키로 동작. 커맨드를 떼기 전에 다음 글자를 눌러도(롤 입력) 단축키 오발동 없이 전환 후 그 글자가 새 입력 소스로 입력됨 (`,` 등 허용 키는 예외). 전환 시 포커스된 화면 하단에 `[한] 두벌식` / `[A] ABC` 알림 표시 (모드: all / manual / off) |
| [`modules/audio_by_location.lua`](modules/audio_by_location.lua) | **Wi-Fi SSID 기준 오디오 자동 전환.** `local_config.lua` 에 장소를 자유롭게 정의하고 장소별 정책 지정: 고정값 또는 기억·복원(`remember`), 블루투스 이어폰 등 개인 기기를 건드리지 않는 스피커 한정 적용(`speakerOnly`), 절전 복귀 시 재적용(`enforceOnWake`), 등록되지 않은 SSID 대비 기본 장소(`fallback`) |
| [`modules/caps_lock.lua`](modules/caps_lock.lua) | **CAPS LOCK 토글 알림.** 켜지면 `[⇪] ABC` (주황 배지, 2초), 꺼지면 `[⇪] abc` (회색, 0.6초). 영어 입력 소스일 때만 표시. 켜고 끄기는 input_source 의 알림 모드를 따름 (`off` 면 숨김) |
| [`modules/bluetooth_device.lua`](modules/bluetooth_device.lua) | **블루투스 기기 단축키 연결 토글 + BLE 근접 자동 재연결.** `local_config.lua` 에 기기(MAC·단축키)를 정의. 단축키로 연결/해제를 토글하고, 실제 오디오 장치 등장/소멸 시점에 알림 표시. `autoReconnect` 기기는 착용한 채 자리를 비워 끊겼다 돌아오면 BLE 광고 재등장(제조사 데이터의 임베디드 MAC 매칭)을 감지해 자동 연결 — 단축키로 끊은 기기는 건드리지 않음. `blueutil` 필요, 자동 재연결은 `helpers/ble-adv-watch` 빌드 필요 |
| [`modules/audio_events.lua`](modules/audio_events.lua) | **hs.audiodevice.watcher 멀티플렉서.** 전역 1개뿐인 오디오 장치 워처 콜백을 여러 모듈이 나눠 쓰도록 구독 방식으로 중계 |
| [`modules/alert.lua`](modules/alert.lua) | **공통 알림 UI.** `hs.alert` 대체. 위치(TOP/CENTER/BOTTOM)·시간(SHORT/NORMAL/LONG) 지정, 배지(글자 또는 아이콘) 지원 |

## 설치

```bash
git clone <repo-url> ~/.hammerspoon
cd ~/.hammerspoon
cp local_config.example.ko.lua local_config.lua   # 장소와 SSID 정의
```

1. Hammerspoon 설치: `brew install --cask hammerspoon`
2. `local_config.lua` 에 장소(SSID + 오디오 정책)를 정의
3. Hammerspoon 실행 후 권한 허용:
   - **손쉬운 사용** (시스템 설정 → 개인정보 보호 및 보안): 키 이벤트 감지(`eventtap`)에 필요
   - **위치 서비스**: macOS Sonoma 이후 SSID 조회에 필요 (없으면 SSID 가 항상 nil)

## 설정 (`local_config.lua`)

머신 전용 설정은 `local_config.lua` 에 둡니다 (커밋 안 됨. 전체 키는 `local_config.example.ko.lua` 참고). 생략한 키는 각 모듈에 적힌 기본값으로 동작합니다. 수정 후 리로드하세요.

| 키 | 사용 모듈 | 기본값 | 설명 |
|---|---|---|---|
| `inputSource.alertMode` | `input_source`, `caps_lock` | `"manual"` | 한/영 전환 알림: `"all"` / `"manual"` / `"off"`. CAPS LOCK 알림도 이 값을 따름 |
| `appInputSource.targetApps` | `app_input_source` | iTerm2, VSCode | 활성화 시 영어로 강제할 앱 번들 ID 목록. 지정하면 기본 목록을 대체 |
| `places` | `audio_by_location` | — | 장소 정의 (SSID + 오디오 정책) |
| `audioByLocation.notify` | `audio_by_location` | `true` | `false` 면 장소 전환 알림 숨김 |
| `bluetooth.devices` | `bluetooth_device` | — | 기기 정의 (이름, MAC, 단축키, `autoReconnect`) |

```lua
return {
  inputSource    = { alertMode = "off" },
  appInputSource = { targetApps = { "com.googlecode.iterm2", "com.microsoft.VSCode" } },
  audioByLocation = { notify = true },
}
```

## 사용법

- 설정 리로드: `⌘⌥⌃R` (또는 메뉴바 아이콘 → Reload Config)
- 터미널 연동(`hs` CLI): `require("hs.ipc")` 로 활성화되어 있음

### 콘솔 명령

Hammerspoon 콘솔 또는 터미널 `hs -c "..."` 에서:

```lua
inputSource.status()             -- 한/영 전환 워처 상태 확인
inputSource.setAlertMode("all")  -- 알림 모드: "all" / "manual" / "off"
inputSource.previewAlert()       -- 알림 디자인 미리보기

audioLoc.status()                -- SSID·장소·출력기기·음소거 상태 확인
audioLoc.reapply()               -- 현재 장소 정책 즉시 재적용
audioLoc.pin()                   -- 지금 상태를 현재 장소 값으로 저장 (기억 장소만)
audioLoc.reset()                 -- 기억값 초기화

btDevice.status()                -- 블루투스 기기 연결·무장·감시 상태 확인
btDevice.toggle("openfit")       -- 기기 연결/해제 토글 (단축키와 동일)

customAlert.show("메시지")       -- 공통 알림 직접 호출
```

## 테스트

```bash
./tests/run.sh
```

통합 테스트는 실행 중인 Hammerspoon 런타임 안에서 돕니다 — 화면에 알림이 뜨고 오디오 상태를 잠깐 건드렸다가 복원하므로, 회의 중이 아닐 때 돌리세요. 현재 환경과 전제 조건이 안 맞는 테스트(미등록 SSID, 블루투스 기기 없음 등)는 SKIP 으로 표시됩니다.

새 테스트는 `tests/test_<기능>.lua` 파일을 만들어 `{ { name = ..., fn = function(t) ... end }, ... }` 를 반환하기만 하면 됩니다 — 파일이 자동 발견되므로 러너 수정이 필요 없습니다. `t` 로 쓸 수 있는 헬퍼: `sleep`, `waitUntil`, `eq`, `truthy`, `skip`.

## 구조

```
~/.hammerspoon/
├── init.lua                    # 진입점: 모듈 로드, 리로드 단축키
├── local_config.lua            # 머신 전용 설정 (SSID 등, 커밋 안 됨)
├── local_config.example.lua    # local_config 템플릿 (영어 주석)
├── local_config.example.ko.lua # local_config 템플릿 (한국어 주석)
└── modules/
    ├── alert.lua               # 공통 알림 UI
    ├── input_source.lua        # 한/영 전환 + 전환 알림
    └── audio_by_location.lua   # 장소별 오디오 자동 전환
```
