# Placer une radio dans Godot avec Codex

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · **Français** · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Codex place le GLB de Tripo Studio MCP dans res://assets/. Dans Godot, la radio mesure 40 cm de large et repose sur la table. Le test vérifie la boîte de collision après rechargement.

![Godot 4.7.2 · A desk prop with a reusable collider](docs/clean.png)

## Lancer l’exemple en local

Avec Godot 4.7.2, lancez ces commandes ou importez project.godot et appuyez sur F6 dans demo.tscn. G affiche les guides, Espace montre le défaut et R réinitialise la scène.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## Points à vérifier

Seul le rayon central touche la boîte. Espace soulève le maillage de 4 cm sans déplacer la boîte.

`400 × 374 × 216 mm` · `ΔY = 0 mm` · `7,584 △` · [JSON](docs/tests.json) · [GLB](assets/radio.glb)

![Godot · ✗](docs/problem.png)

[Résultats mesurés](docs/results.md) · [Procédure et dépannage](docs/workflow.md) · [Consignes pour l’agent](SKILL.md)

## Créer votre propre modèle

Une fois les outils installés, l’exemple fonctionne hors ligne. Pour créer un modèle, utilisez Tripo Studio MCP dans un agent compatible. Copiez la demande ci-dessous uniquement si la connexion manque.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Connectez-vous dans le navigateur et vérifiez les outils. Confirmez les entrées et le coût estimé en crédits avant de lancer une tâche en ligne. Ne partagez jamais vos identifiants dans la conversation.

[Tripo Studio MCP · Guide de connexion](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_b_readme_v1) · [Exemple généré par IA](NOTICE.md) · [JSON](docs/run.json)
