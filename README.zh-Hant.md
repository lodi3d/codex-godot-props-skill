# 用 Codex 把收音機放上 Godot 的桌面

[English](README.md) · [简体中文](README.zh.md) · **繁體中文** · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

讓 Codex 把 Tripo Studio MCP 匯出的 GLB 存入 res://assets/，在 Godot 校準大小和落點。收音機寬 40 公分，重開場景後檢查盒狀碰撞體。

![Godot 4.7.2 · A desk prop with a reusable collider](docs/clean.png)

## 先執行本機範例

在專案目錄用 Godot 4.7.2 執行下方指令，或匯入 project.godot、開啟 demo.tscn 後按 F6。G 顯示輔助線，空白鍵切換錯誤範例，R 重設。

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## 驗收重點

中心射線應命中，盒外射線應通過。空白鍵將模型抬高 4 公分，碰撞體仍在原處。

`400 × 374 × 216 mm` · `ΔY = 0 mm` · `7,584 △` · [JSON](docs/tests.json) · [GLB](assets/radio.glb)

![Godot · ✗](docs/problem.png)

[實測結果](docs/results.md) · [操作步驟與疑難排解](docs/workflow.md) · [助理操作指引](SKILL.md)

## 換成自己的模型

安裝相依套件後即可離線執行範例。要製作自己的模型，請在相容的 AI 助理中使用 Tripo Studio MCP。尚未連線時才需貼上下方的安裝指令。

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

請在瀏覽器登入，先確認工具可用。送出雲端工作前，確認輸入內容與預估點數。請勿在對話中提供憑證。

[Tripo Studio MCP · 設定說明](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_b_readme_v1) · [AI 生成範例](NOTICE.md) · [JSON](docs/run.json)
