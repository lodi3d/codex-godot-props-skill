# วางวิทยุบนโต๊ะใน Godot ด้วย Codex

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · **ไทย**

Codex บันทึก GLB จาก Tripo Studio MCP ลงใน res://assets/ แล้วใช้ Godot ปรับความกว้างวิทยุเป็น 40 ซม. และวางบนโต๊ะ จากนั้นเปิดฉากใหม่เพื่อตรวจกล่องชน

![Godot 4.7.2 · A desk prop with a reusable collider](docs/clean.png)

## รันตัวอย่างบนเครื่อง

ใช้ Godot 4.7.2 เรียกคำสั่งด้านล่าง หรือนำเข้า project.godot แล้วกด F6 ใน demo.tscn กด G เพื่อดูเส้นช่วยวัด กดเว้นวรรคเพื่อดูตัวอย่างข้อผิดพลาด และกด R เพื่อรีเซ็ต

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## สิ่งที่ต้องตรวจสอบ

เฉพาะรังสีตรงกลางควรชนกล่อง กดเว้นวรรคเพื่อยกเมชขึ้น 4 ซม. โดยกล่องอยู่ที่เดิม

`400 × 374 × 216 mm` · `ΔY = 0 mm` · `7,584 △` · [JSON](docs/tests.json) · [GLB](assets/radio.glb)

![Godot · ✗](docs/problem.png)

[ผลการวัด](docs/results.md) · [ขั้นตอนและการแก้ปัญหา](docs/workflow.md) · [คำแนะนำสำหรับเอเจนต์](SKILL.md)

## สร้างโมเดลของคุณเอง

เมื่อติดตั้งเครื่องมือแล้วจะรันตัวอย่างแบบออฟไลน์ได้ หากต้องการสร้างโมเดลใหม่ ให้ใช้ Tripo Studio MCP ในเอเจนต์ที่รองรับ วางคำขอด้านล่างเฉพาะเมื่อยังไม่ได้เชื่อมต่อ

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

เข้าสู่ระบบผ่านเบราว์เซอร์แล้วตรวจสอบรายการเครื่องมือ ยืนยันข้อมูลนำเข้าและจำนวนเครดิตโดยประมาณก่อนเริ่มงานบนคลาวด์ อย่าส่งข้อมูลเข้าสู่ระบบในแชต

[Tripo Studio MCP · วิธีเชื่อมต่อ](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_b_readme_v1) · [ตัวอย่างที่สร้างด้วย AI](NOTICE.md) · [JSON](docs/run.json)
