# Bring a 3D radio into Godot with Codex

**English** · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Ask Codex to save a Tripo Studio MCP export under res://assets/ and fit it to the desk in Godot. This example places a 40 cm radio on its feet and verifies the box collider after a fresh reload.

![Godot 4.7.2 · A desk prop with a reusable collider](docs/clean.png)

## Run the sample locally

Use Godot 4.7.2 in the project folder. Run the commands below or import project.godot and press F6 with demo.tscn open. Press G for guides, Space for a deliberately bad fit and R to reset.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## What to check

A ray through the center should hit the box. Another just outside should miss. Space lifts the mesh 4 cm away from its collider.

`400 × 374 × 216 mm` · `ΔY = 0 mm` · `7,584 △` · [JSON](docs/tests.json) · [GLB](assets/radio.glb)

![Godot · ✗](docs/problem.png)

To write a reusable scene, run `godot --headless -- --save` in a fresh copy. This creates `res://fitted_radio.tscn` once. The GLB and its textures must stay in the project.

[Measured results](docs/results.md) · [Workflow and troubleshooting](docs/workflow.md) · [Agent instructions](SKILL.md)

## Make a new asset

The example is ready to run offline after setup. To create your own version, use Tripo Studio MCP in a compatible agent. Paste the setup request below only if the service is missing.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Sign in through the browser and verify the tools first. Confirm inputs and the credit estimate before a cloud task. Never put credentials in chat.

[Tripo Studio MCP · Setup guide](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_b_readme_v1) · [AI-generated sample](NOTICE.md) · [JSON](docs/run.json)
