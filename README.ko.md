# Codex로 Godot 책상 위에 라디오 놓기

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · **한국어** · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Codex로 Tripo Studio MCP의 GLB를 res://assets/에 저장합니다. Godot에서 라디오 폭을 40cm로 맞춰 책상에 놓고 장면을 다시 열어 박스 충돌체를 확인합니다.

![Godot 4.7.2 · A desk prop with a reusable collider](docs/clean.png)

## 로컬에서 예제 실행

Godot 4.7.2로 프로젝트에서 아래 명령을 실행하거나 project.godot를 가져오고 demo.tscn에서 F6을 누릅니다. G는 안내선, 스페이스는 오류 예시, R은 초기화입니다.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## 확인할 항목

중앙 광선만 박스에 닿습니다. 스페이스를 누르면 메시만 4cm 올라갑니다.

`400 × 374 × 216 mm` · `ΔY = 0 mm` · `7,584 △` · [JSON](docs/tests.json) · [GLB](assets/radio.glb)

![Godot · ✗](docs/problem.png)

[측정 결과](docs/results.md) · [작업 순서와 문제 해결](docs/workflow.md) · [에이전트 지침](SKILL.md)

## 내 모델 만들기

필요한 도구를 설치하면 예제는 오프라인으로 실행됩니다. 새 모델을 만들 때는 호환되는 에이전트에서 Tripo Studio MCP를 사용하세요. 아직 연결하지 않았다면 아래 요청을 붙여넣으세요.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

브라우저에서 로그인하고 도구 목록부터 확인하세요. 클라우드 작업 전에는 입력과 예상 크레딧을 확인하세요. 채팅에 인증 정보를 올리지 마세요.

[Tripo Studio MCP · 연결 가이드](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_b_readme_v1) · [AI 생성 예제](NOTICE.md) · [JSON](docs/run.json)
