# Posicione um rádio no Godot com Codex

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · **Português** · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

O Codex salva o GLB do Tripo Studio MCP em res://assets/. No Godot, o rádio fica com 40 cm de largura e apoiado na mesa. O teste confere a caixa de colisão após recarregar a cena.

![Godot 4.7.2 · A desk prop with a reusable collider](docs/clean.png)

## Executar o exemplo localmente

No Godot 4.7.2, execute os comandos ou importe project.godot e pressione F6 em demo.tscn. G mostra as guias, Espaço simula a falha e R restaura a cena.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## O que verificar

Só o raio central atinge a caixa. Espaço levanta a malha 4 cm e mantém a caixa na mesa.

`400 × 374 × 216 mm` · `ΔY = 0 mm` · `7,584 △` · [JSON](docs/tests.json) · [GLB](assets/radio.glb)

![Godot · ✗](docs/problem.png)

[Resultados medidos](docs/results.md) · [Etapas e solução de problemas](docs/workflow.md) · [Instruções para o agente](SKILL.md)

## Criar seu próprio modelo

Após instalar as dependências, o exemplo funciona offline. Para criar um modelo, use o Tripo Studio MCP com um agente compatível. Cole o pedido abaixo apenas se a conexão ainda não estiver configurada.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Entre pelo navegador e confira as ferramentas. Confirme os dados de entrada e a estimativa de créditos antes de iniciar uma tarefa na nuvem. Não envie credenciais pelo chat.

[Tripo Studio MCP · Guia de conexão](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_b_readme_v1) · [Exemplo gerado por IA](NOTICE.md) · [JSON](docs/run.json)
