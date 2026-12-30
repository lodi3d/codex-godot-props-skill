# Letakkan radio di meja Godot dengan Codex

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · **Bahasa Indonesia** · [ไทย](README.th.md)

Codex menyimpan GLB dari Tripo Studio MCP ke res://assets/. Godot mengatur lebar radio menjadi 40 cm dan meletakkannya di meja. Uji kotak tabrakan setelah adegan dibuka ulang.

![Godot 4.7.2 · A desk prop with a reusable collider](docs/clean.png)

## Jalankan contoh di komputer

Jalankan perintah dengan Godot 4.7.2 atau impor project.godot lalu tekan F6 di demo.tscn. G menampilkan panduan, Spasi memicu kesalahan dan R mengatur ulang.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## Hal yang perlu diperiksa

Hanya sinar tengah yang mengenai kotak. Spasi mengangkat mesh 4 cm sementara kotak tetap di tempat.

`400 × 374 × 216 mm` · `ΔY = 0 mm` · `7,584 △` · [JSON](docs/tests.json) · [GLB](assets/radio.glb)

![Godot · ✗](docs/problem.png)

[Hasil pengukuran](docs/results.md) · [Panduan dan pemecahan masalah](docs/workflow.md) · [Petunjuk untuk agen](SKILL.md)

## Buat model sendiri

Setelah dependensi terpasang, contoh dapat dijalankan secara luring. Untuk membuat model baru, gunakan Tripo Studio MCP di agen yang kompatibel. Tempel permintaan berikut hanya jika belum terhubung.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Masuk melalui peramban dan periksa daftar alat. Konfirmasikan masukan dan perkiraan kredit sebelum memulai tugas cloud. Jangan bagikan informasi masuk di obrolan.

[Tripo Studio MCP · Panduan koneksi](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_b_readme_v1) · [Contoh buatan AI](NOTICE.md) · [JSON](docs/run.json)
