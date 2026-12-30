# Поставьте радио на стол в Godot с Codex

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · **Русский** · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Codex сохраняет GLB из Tripo Studio MCP в res://assets/. В Godot приёмник масштабируется до ширины 40 см и ставится на стол. После перезагрузки тест проверяет коллизию.

![Godot 4.7.2 · A desk prop with a reusable collider](docs/clean.png)

## Запуск примера на компьютере

В Godot 4.7.2 выполните команды или импортируйте project.godot и нажмите F6 в demo.tscn. G включает направляющие, пробел показывает ошибку, R сбрасывает сцену.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## Что проверить

Только центральный луч попадает в коллайдер. Пробел поднимает сетку на 4 см, оставляя коллайдер на месте.

`400 × 374 × 216 mm` · `ΔY = 0 mm` · `7,584 △` · [JSON](docs/tests.json) · [GLB](assets/radio.glb)

![Godot · ✗](docs/problem.png)

[Результаты замеров](docs/results.md) · [Порядок действий и устранение ошибок](docs/workflow.md) · [Инструкция для агента](SKILL.md)

## Как создать свою модель

После установки зависимостей пример работает без интернета. Для создания своей модели используйте Tripo Studio MCP в совместимом агенте. Вставьте запрос ниже, только если подключения ещё нет.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Войдите через браузер и проверьте список инструментов. До запуска облачной задачи подтвердите входные данные и оценку расхода кредитов. Не отправляйте данные для входа в чат.

[Tripo Studio MCP · Настройка подключения](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_b_readme_v1) · [Пример создан с помощью ИИ](NOTICE.md) · [JSON](docs/run.json)
