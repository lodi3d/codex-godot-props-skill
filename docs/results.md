# Save, reopen and measure

Godot 4.7.2 stable, macOS, Compatibility renderer. The sample was generated with Tripo Studio MCP from Codex. It was imported into a fresh project copy without the .godot cache. The checks ran both before and after a process restart. All lengths use Godot units treated as metres.

| Check | Fitted | Raised mesh |
| --- | ---: | ---: |
| Lowest vertex above table | 0 mm | 40 mm |
| Collider center error | 0 mm | 40 mm |
| Top surface offset | <0.001 mm | 40 mm |
| Center ray | Hit | Hit |
| Outside ray | Miss | Miss |
| Mapped imported surfaces | 1 of 1 | 1 of 1 |

A ray can hit the correct box while the mesh floats above it. Checking the visual bounds catches the mismatch. The 7,584 triangles belong to the visual GLB. The physics shape is a box.

[Recorded JSON](tests.json) · [Scene](clean.png) · [Deliberate failure](problem.png)

## Repeat the acceptance checks

```sh
godot --headless --editor --import
godot --headless -- --test
godot --headless -- --reopen
godot --headless -- --save
godot --headless --script scripts/review.gd
```

The test loads the saved scene without reusing the PackedScene cache and waits for physics. It accepts the initial and restored placement and rejects the shifted one. A separate process opens the res:// copy. It removes one surface material in memory to prove the texture check responds. The checks require albedo, normal, roughness and metallic texture bindings. They do not judge artistic quality.

We also passed a missing GLB path and attempted a second save to the same file. Both returned a failure status and the existing scene was unchanged. The viewer captures above came from the Godot viewport. To capture your own, run `godot --resolution 1280x800 -- --capture=preview.png` with a new output name. Add `--control --guide` after the separator to show the negative case.
