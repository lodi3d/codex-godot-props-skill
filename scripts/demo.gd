extends Node3D

const Fit = preload("res://scripts/fit.gd")
const CACHE := "user://radio_fixture.tscn"
const OUTPUT := "res://fitted_radio.tscn"
const FOCUS := Vector3(0, .183, 0)
const SPAN := .68
var main: Node3D
var camera: Camera3D
var azimuth := -29.0
var elevation := 18.0
var zoom := 1.0
var guide: Node3D
var quality: Label
var caption: Label
var extras: Label
var headline: Label
var bad := false
var verified := false
var rest_y := 0.0
var args := OS.get_cmdline_user_args()


func _ready() -> void:
    if "--reopen" in args:
        if not FileAccess.file_exists(CACHE):
            fail("Run once before --reopen.")
            return
        main = (ResourceLoader.load(CACHE, "PackedScene", ResourceLoader.CACHE_MODE_IGNORE) as PackedScene).instantiate()
    else:
        var source := Fit.DEFAULT
        for a in args:
            if a.begins_with("--input="):
                source = a.trim_prefix("--input=")
        if not source.begins_with("res://assets/") or ".." in source or not source.ends_with(".glb") or not ResourceLoader.exists(source):
            fail("Import a local GLB under res://assets/ before running the scene.")
            return
        var packed := load(source) as PackedScene
        if packed == null:
            fail("Input is not an imported scene.")
            return
        var draft := Fit.assemble(packed)
        if draft == null:
            fail("The mesh is empty or has no volume.")
            return
        main = Fit.save_and_reload(draft, CACHE)
        draft.free()
    if main == null:
        fail("Could not reload the saved scene.")
        return
    add_child(main)
    rest_y = main.get_node("Pivot").position.y
    await get_tree().physics_frame
    await get_tree().physics_frame
    var world := get_world_3d().direct_space_state
    var clean := Fit.inspect(main, world)
    print("FITTED ", JSON.stringify(clean))
    change(true)
    await get_tree().physics_frame
    await get_tree().physics_frame
    var broken := Fit.inspect(main, world)
    print("CONTROL ", JSON.stringify(broken))
    change(false)
    await get_tree().physics_frame
    await get_tree().physics_frame
    var fixed := Fit.inspect(main, world)
    verified = clean.ok and not broken.ok and fixed.ok
    if not verified:
        fail("A check failed. Read FITTED and CONTROL, including the textures and physics probes.")
        return
    if "--save" in args:
        if FileAccess.file_exists(OUTPUT):
            fail("Output already exists. Move it away or keep the existing scene.")
            return
        var persisted := Fit.save_and_reload(main, OUTPUT)
        if persisted == null:
            fail("Could not write the fitted scene under res://.")
            return
        persisted.free()
        print("CREATED ", OUTPUT)
    print("CHECKED reload, positive, negative and restored.")
    if DisplayServer.get_name() == "headless":
        get_tree().quit()
        return
    stage()
    overlay()
    refresh(fixed)
    if "--control" in args:
        change(true)
        refresh(broken)
    if "--guide" in args:
        guide.visible = true
    for opt in args:
        if opt.begins_with("--capture="):
            for _i in range(5):
                await RenderingServer.frame_post_draw
            var frame := get_viewport().get_texture().get_image()
            var target := opt.trim_prefix("--capture=")
            if not target.ends_with(".png") or FileAccess.file_exists(target) or frame.save_png(target) != OK:
                fail("Choose a new PNG path with a writable parent folder.")
                return
            print("CAPTURED ", frame.get_size())
            get_tree().quit()
            return


func fail(message: String) -> void:
    push_error(message)
    get_tree().quit(1)


func change(value: bool) -> void:
    bad = value
    main.get_node("Pivot").position.y = rest_y + .04 if bad else rest_y


func style(color: Color, unlit: bool = false) -> StandardMaterial3D:
    var mat := StandardMaterial3D.new()
    mat.albedo_color = color
    mat.roughness = .8
    if unlit:
        mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
    return mat


func block(parent: Node3D, size: Vector3, pos: Vector3, color: Color, unlit := false) -> void:
    var mesh := BoxMesh.new()
    mesh.size = size
    var obj := MeshInstance3D.new()
    obj.mesh = mesh
    obj.material_override = style(color,unlit)
    obj.position = pos
    if unlit:
        obj.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
    parent.add_child(obj)


func sun(angles: Vector3, energy: float, tint: Color, shadows: bool) -> void:
    var key := DirectionalLight3D.new()
    add_child(key)
    key.rotation_degrees = angles
    key.light_color = tint
    key.light_energy = energy
    key.shadow_enabled = shadows
    key.directional_shadow_max_distance = SPAN*5
    key.directional_shadow_mode = DirectionalLight3D.SHADOW_ORTHOGONAL
    key.shadow_bias = .015
    key.shadow_normal_bias = 1.0


func stage() -> void:
    var env := Environment.new()
    env.background_mode = Environment.BG_COLOR
    env.background_color = Color("#18232f")
    env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    env.ambient_light_color = Color("#e2f1ff")
    env.ambient_light_energy = .42
    env.tonemap_mode = Environment.TONE_MAPPER_LINEAR
    var skies := WorldEnvironment.new()
    skies.environment = env
    add_child(skies)
    sun(Vector3(-48, -33, -7), .58, Color("#fff2dc"),true)
    sun(Vector3(-22, 128, 0), .34, Color("#adcfff"),false)
    sun(Vector3(-17, 65, 0), .17, Color("#fff6e0"),false)
    camera = Camera3D.new()
    camera.projection = Camera3D.PROJECTION_ORTHOGONAL
    camera.near = SPAN*.01
    camera.far = SPAN*50
    add_child(camera)
    camera.current = true
    aim()
    var ground := MeshInstance3D.new()
    var plane := PlaneMesh.new()
    plane.size = Vector2.ONE*SPAN*50
    ground.mesh = plane
    var surf := ShaderMaterial.new()
    surf.shader = preload("res://scripts/ground.gdshader")
    surf.set_shader_parameter("spacing", .05)
    surf.set_shader_parameter("span", SPAN)
    ground.material_override = surf
    add_child(ground)
    guide = Node3D.new()
    add_child(guide)
    guide.visible = false
    var hit := main.get_node("Envelope") as CollisionShape3D
    var box := (hit.shape as BoxShape3D).size
    var line := .0013
    var tint := Color("#81efc6")
    for i in [-1,1]:
        for j in [-1,1]:
            block(guide,Vector3(box.x,line,line),hit.position+Vector3(0,box.y*i,box.z*j)*.5,tint,true)
            block(guide,Vector3(line,box.y,line),hit.position+Vector3(box.x*i,0,box.z*j)*.5,tint,true)
            block(guide,Vector3(line,line,box.z),hit.position+Vector3(box.x*i,box.y*j,0)*.5,tint,true)


func aim() -> void:
    var h := deg_to_rad(elevation)
    var a := deg_to_rad(azimuth)
    var dir := Vector3(sin(a)*cos(h),sin(h),cos(a)*cos(h))
    camera.position = FOCUS + dir*SPAN*4.0
    camera.look_at(FOCUS,Vector3.UP)
    camera.size = SPAN * zoom


func label(layer: CanvasLayer, txt: String, size: int, x: int, y: int, color: Color) -> Label:
    var l := Label.new()
    l.text = txt
    l.add_theme_font_size_override("font_size",size)
    l.add_theme_color_override("font_color",color)
    l.position = Vector2(x,y)
    layer.add_child(l)
    return l


func overlay() -> void:
    var layer := CanvasLayer.new()
    add_child(layer)
    var white := Color("#f6faff")
    var muted := Color("#b2c7d8")
    label(layer, "GODOT  4    /    PROP PLACEMENT", 16,46,32,Color("#ffcf85"))
    headline = label(layer,"Table radio",38,44,59,white)
    quality = label(layer,"",22,950,36,white)
    quality.size.x = 282
    quality.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
    caption = label(layer,"",18,46,702,white)
    extras = label(layer,"",16,46,741,muted)
    var keys := label(layer,"Drag   Orbit      Wheel   Zoom      G   Guides      Space   Test      R   Reset",16,652,741,muted)
    keys.size.x = 580
    keys.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT


func refresh(report: Dictionary) -> void:
    quality.text = "CHECK PASSED" if report.ok else "CONTROL FAILED"
    quality.add_theme_color_override("font_color",Color("#81efc6") if report.ok else Color("#ff9c81"))
    caption.text = "400 mm wide     /     %.1f mm above desk     /     %.1f mm collider offset" % [report.floor_error_m*1000, report.center_error_m*1000]
    extras.text = "%d asset triangles   /   %d of %d surfaces with maps   /   Reloaded" % [report.triangles,report.textures.pbr_surfaces,report.textures.surfaces]


func _unhandled_input(event: InputEvent) -> void:
    if not verified or camera == null:
        return
    if event is InputEventMouseMotion and event.button_mask & MOUSE_BUTTON_MASK_LEFT:
        azimuth -= event.relative.x*.24
        elevation = clampf(elevation+event.relative.y*.2,4.0,75.0)
        aim()
    if event is InputEventMouseButton and event.pressed:
        if event.button_index==MOUSE_BUTTON_WHEEL_UP:
            zoom = maxf(.38,zoom-.08)
        elif event.button_index==MOUSE_BUTTON_WHEEL_DOWN:
            zoom = minf(1.8,zoom+.08)
        aim()
    if event is InputEventKey and event.pressed and not event.echo:
        if event.keycode == KEY_G:
            guide.visible = not guide.visible
        if event.keycode == KEY_R:
            azimuth = -29.0
            elevation = 18.0
            zoom = 1.0
            guide.visible = false
            aim()
        if event.keycode == KEY_SPACE or event.keycode == KEY_R:
            change(not bad if event.keycode==KEY_SPACE else false)
            await get_tree().physics_frame
            await get_tree().physics_frame
            refresh(Fit.inspect(main,get_world_3d().direct_space_state))
