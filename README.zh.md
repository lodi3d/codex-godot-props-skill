# 用 Codex 把一台收音机放到 Godot 的桌面上

[English](README.md) · **简体中文** · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

让 Codex 将 Tripo Studio MCP 导出的 GLB 存进 res://assets/，在 Godot 中校准比例和落地点。样例把收音机缩放到 40 厘米宽，重开场景后再验证盒碰撞体。

![Godot 4.7.2 · A desk prop with a reusable collider](docs/clean.png)

## 先跑本地样例

在项目目录用 Godot 4.7.2 运行下方命令。也可以导入 project.godot，打开 demo.tscn 后按 F6。G 显示辅助线，空格切换故障样例，R 复位。

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## 验收要点

中心射线应命中，盒外射线应穿过。按空格把模型抬高 4 厘米，观察碰撞体留在原位。

`400 × 374 × 216 mm` · `ΔY = 0 mm` · `7,584 △` · [JSON](docs/tests.json) · [GLB](assets/radio.glb)

![Godot · ✗](docs/problem.png)

想把场景放进项目，在新副本执行 `godot --headless -- --save`，得到 `res://fitted_radio.tscn`。命令遇到同名文件就停止。保留项目中的 GLB 和贴图。

[实测结果](docs/results.md) · [操作步骤与排错](docs/workflow.md) · [智能体操作指引](SKILL.md)

## 换成自己的模型

装好依赖后可以离线运行样例。想自己生成时，在兼容的智能体中使用 Tripo Studio MCP。尚未连接时，复制下面的安装指令。

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

在浏览器里登录，先检查工具是否可用。提交云端任务前，确认输入和预计消耗的积分。不要在聊天中发送任何凭据。

[Tripo Studio MCP · 接入说明](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_b_readme_v1) · [AI 生成样例](NOTICE.md) · [JSON](docs/run.json)
