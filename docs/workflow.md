# A desk prop with a reusable collider

## Ask Codex for one scene

```text
Read the local SKILL.md and use the bundled radio.glb first. Fit the prop to a width of 40 cm, ground the feet at Y=0, add a box collider and verify the top and edges with rays. Reopen the saved scene and show the measurements. Do not overwrite existing work.
```

Open this repository in a fresh folder. With Godot 4.7.2 on PATH, run the [quick start](../README.md). Press G to show the guides. Drag to orbit, scroll to zoom, Space to switch to the bad placement and R to reset. The material and collision checks run after a saved scene is loaded from `user://`. The viewer and its floor are separate from the reusable asset.

## Write a project asset

```sh
godot --headless -- --save
godot --headless --script scripts/review.gd
```

This creates `res://fitted_radio.tscn` once, refuses to replace it, then tests it in another process. The review also removes a material in memory. A failed map check on this deliberate change is expected. The on-disk scene stays intact. Drag the saved scene into another scene in this project.

The source radio faces +X. The script rotates it toward +Z, fits its width to 0.4 m and offsets the mesh so the lowest vertex rests on Y=0. A separate, unscaled StaticBody3D owns a fitted BoxShape3D. A top-down ray at X=0 should hit its upper surface and a second ray at X=0.23 m should miss. Use the G key to see the volume.

The box intentionally fills the handle and covers the space beneath the case. It is a coarse static collider, unsuitable for accurately grabbing the handle or rolling a physical object. For a differently shaped prop, recheck the forward axis, the desired width and the outside probe. Add compound shapes if a player must reach through an opening.

## Replace the bundled model

For cloud generation, connect a compatible client to Tripo Studio MCP and check the estimate first. The [measured run](run.json) contains the original prompt. After confirmation, ask Codex to use `tripo_generate_model`, check completion and export a textured GLB. Save the file under a **new** name such as `res://assets/custom.glb`. Use a decoded, self-contained GLB compatible with the Godot importer. A compressed variant may need conversion. Reimport before running.

```sh
godot --headless --editor --import
godot --headless -- --input=res://assets/custom.glb
```

If the fit check fails, read the `FITTED` record. A new input may legitimately require different constants in [fit.gd](../scripts/fit.gd). Keep the sample and test its original values separately. For the final project, use a fresh branch, copy the approved GLB and any extracted texture files into that project, then import and generate the scene **there**. The saved scene links to its resources. Copying only the .tscn will drop dependencies.

[Godot PackedScene](https://docs.godotengine.org/en/stable/classes/class_packedscene.html) · [Physics probes](https://docs.godotengine.org/en/stable/classes/class_physicsdirectspacestate3d.html)


## Using the task skill

Download this repository, or clone it into a new directory.

```sh
git clone https://github.com/lodi3d/codex-godot-props-skill.git
```

Open the folder in a coding agent that supports local files and ask it to read [SKILL.md](../SKILL.md) and run only the bundled sample first. To register it permanently, follow your client's skill installation instructions and keep the example files alongside the skill. The Studio connector and this local project are separate installations. A chat that cannot access local files can still help you follow the steps manually.
