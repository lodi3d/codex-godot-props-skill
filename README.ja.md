# Codex で Godot の机にラジオを置く

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · **日本語** · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Codex で Tripo Studio MCP の GLB を res://assets/ に保存します。Godot でラジオの幅を 40 cm に合わせ、机に接地させてからシーンを開き直し、箱型の当たり判定を確認します。

![Godot 4.7.2 · A desk prop with a reusable collider](docs/clean.png)

## サンプルをローカルで実行

Godot 4.7.2 で下記のコマンドを実行するか、project.godot をインポートして demo.tscn で F6 を押します。G でガイド、スペースで失敗例、R でリセットします。

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## 確認する項目

中央のレイだけが箱に当たります。スペースでメッシュだけが 4 cm 浮きます。

`400 × 374 × 216 mm` · `ΔY = 0 mm` · `7,584 △` · [JSON](docs/tests.json) · [GLB](assets/radio.glb)

![Godot · ✗](docs/problem.png)

[測定結果](docs/results.md) · [手順とトラブル対処](docs/workflow.md) · [エージェント向け手順](SKILL.md)

## 新しいモデルを作る

環境を整えれば、サンプルはオフラインで動きます。自分で生成するには、対応エージェントで Tripo Studio MCP を使います。未接続の場合のみ、下の依頼文を貼り付けてください。

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

ブラウザーでログインし、利用できるツールを確認します。クラウドで実行する前に入力と消費クレジットの見積もりを確認し、認証情報はチャットに書かないでください。

[Tripo Studio MCP · 接続ガイド](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_b_readme_v1) · [AI 生成サンプル](NOTICE.md) · [JSON](docs/run.json)
