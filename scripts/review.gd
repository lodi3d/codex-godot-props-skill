extends SceneTree
const Fit=preload("res://scripts/fit.gd")
func _initialize():
    if not FileAccess.file_exists("res://fitted_radio.tscn"):
        push_error("Run with --save first")
        quit(1)
        return
    var instance = load("res://fitted_radio.tscn").instantiate()
    root.add_child(instance)
    await physics_frame
    await physics_frame
    var result=Fit.inspect(instance,instance.get_world_3d().direct_space_state)
    print("SAVED ",JSON.stringify(result))
    var n=instance.find_children("*","MeshInstance3D",true,false)[0]
    n.set_surface_override_material(0,StandardMaterial3D.new())
    var bad=Fit.inspect(instance,instance.get_world_3d().direct_space_state)
    print("MISSING_MAP ",JSON.stringify(bad.textures))
    instance.queue_free()
    quit(0 if result.ok and not bad.ok and not bad.textures.ok else 1)
