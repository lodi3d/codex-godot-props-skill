# Поставте радіоприймач на стіл у Godot із Codex

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · **Українська** · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Codex зберігає GLB від Tripo Studio MCP у res://assets/. Godot задає ширину радіоприймача 40 см і ставить його на стіл. Після перезапуску перевіряється колізія.

![Godot 4.7.2 · A desk prop with a reusable collider](docs/clean.png)

## Запуск прикладу на комп’ютері

У Godot 4.7.2 виконайте команди або імпортуйте project.godot і натисніть F6 у demo.tscn. G показує напрямні, пробіл відтворює збій, R скидає сцену.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## Що перевірити

Лише центральний промінь влучає в колайдер. Пробіл підіймає сітку на 4 см, залишаючи колайдер на місці.

`400 × 374 × 216 mm` · `ΔY = 0 mm` · `7,584 △` · [JSON](docs/tests.json) · [GLB](assets/radio.glb)

![Godot · ✗](docs/problem.png)

[Результати вимірювань](docs/results.md) · [Послідовність дій і виправлення помилок](docs/workflow.md) · [Вказівки для агента](SKILL.md)

## Як створити власну модель

Після встановлення залежностей приклад працює без інтернету. Для створення моделі використовуйте Tripo Studio MCP у сумісному агенті. Вставте запит нижче, лише якщо підключення ще немає.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Увійдіть через браузер і перевірте список інструментів. До запуску хмарного завдання підтвердьте вхідні дані та очікувані витрати кредитів. Не надсилайте облікові дані в чат.

[Tripo Studio MCP · Налаштування](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_b_readme_v1) · [Приклад створено за допомогою ШІ](NOTICE.md) · [JSON](docs/run.json)
