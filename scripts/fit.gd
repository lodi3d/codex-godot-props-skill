extends RefCounted

# Use imported PackedScenes. Preserve the GLB's internal node hierarchy.
const DEFAULT := "res://assets/radio.glb"
const TOL := 0.001


static func points(root: Node3D) -> PackedVector3Array:
    var vertices := PackedVector3Array()
    _collect(root, Transform3D.IDENTITY, vertices)
    return vertices


static func _collect(node: Node, parent_xf: Transform3D, vertices: PackedVector3Array) -> void:
    var xf := parent_xf
    if node is Node3D:
        xf = parent_xf * (node as Node3D).transform
    if node is MeshInstance3D and node.mesh != null:
        vertices.append_array(xf * node.mesh.get_faces())
    for child in node.get_children():
        _collect(child, xf, vertices)


static func bounds(vertices: PackedVector3Array) -> AABB:
    if vertices.is_empty():
        return AABB()
    var box := AABB(vertices[0], Vector3.ZERO)
    for vertex in vertices:
        box = box.expand(vertex)
    return box


static func textures(root: Node) -> Dictionary:
    var count := 0
    var complete := 0
    for n in root.find_children("*", "MeshInstance3D", true, false):
        var node := n as MeshInstance3D
        for index in node.mesh.get_surface_count():
            count += 1
            var m := node.get_active_material(index) as StandardMaterial3D
            if m != null and m.albedo_texture != null and m.normal_enabled and m.normal_texture != null and m.roughness_texture != null and m.metallic_texture != null:
                complete += 1
    return {"surfaces": count, "pbr_surfaces": complete, "ok": count > 0 and count == complete}


static func add(parent: Node, node: Node, name: String, root: Node) -> void:
    node.name = name
    parent.add_child(node)
    node.owner = root


static func model(asset: PackedScene, width: float) -> Node3D:
    var instance := asset.instantiate() as Node3D
    if instance == null:
        return null
    # These examples face +X. Godot cameras for this demo look from +Z.
    var pivot := Node3D.new()
    pivot.add_child(instance)
    pivot.rotation.y = -PI * .5
    var box := bounds(points(pivot))
    if not box.has_volume() or box.size.x <= TOL:
        pivot.free()
        return null
    var factor := width / box.size.x
    pivot.scale = Vector3.ONE * factor
    pivot.position = -Vector3(box.get_center().x, box.position.y, box.get_center().z) * factor
    return pivot


static func save_and_reload(scene: Node3D, file: String) -> Node3D:
    var packed := PackedScene.new()
    if packed.pack(scene) != OK or ResourceSaver.save(packed, file) != OK:
        return null
    var loaded := ResourceLoader.load(file, "PackedScene", ResourceLoader.CACHE_MODE_IGNORE) as PackedScene
    if loaded == null:
        return null
    return loaded.instantiate() as Node3D


static func ray(space: PhysicsDirectSpaceState3D, start: Vector3, end: Vector3) -> Dictionary:
    var query := PhysicsRayQueryParameters3D.create(start, end, 1)
    query.hit_back_faces = true
    return space.intersect_ray(query)


const WIDTH := .4


static func assemble(asset: PackedScene) -> Node3D:
    var pivot := model(asset, WIDTH)
    if pivot == null:
        return null
    var body := StaticBody3D.new()
    body.name = "TableRadio"
    add(body, pivot, "Pivot", body)
    pivot.get_child(0).owner = body
    var box := bounds(points(pivot))
    var shape := BoxShape3D.new()
    shape.size = box.size
    var collision := CollisionShape3D.new()
    collision.shape = shape
    collision.position = box.get_center()
    add(body, collision, "Envelope", body)
    return body


static func inspect(root: Node3D, space: PhysicsDirectSpaceState3D) -> Dictionary:
    var verts := points(root)
    var box := bounds(verts)
    if not box.has_volume():
        return {"ok": false, "problem": "empty-geometry"}
    var shape := root.get_node("Envelope") as CollisionShape3D
    var collider := shape.shape as BoxShape3D
    var foot := absf(box.position.y)
    var size_delta := (collider.size - box.size).length()
    var center_delta := (shape.position - box.get_center()).length()
    var hit := ray(space, Vector3(0,1,0), Vector3(0,-.2,0))
    var outside := ray(space, Vector3(.23,1,0), Vector3(.23,-.2,0))
    var top_error := absf(hit.position.y - box.end.y) if not hit.is_empty() else -1.0
    var mats := textures(root)
    var passes := foot<TOL and absf(box.size.x-WIDTH)<TOL and size_delta<TOL and center_delta<TOL
    passes = passes and hit.get("collider")==root and outside.is_empty() and top_error>=0 and top_error<TOL and mats.ok
    return {"ok":passes, "triangles": int(verts.size() / 3), "textures":mats,
        "dimensions_m":[box.size.x,box.size.y,box.size.z], "floor_error_m":foot,
        "center_error_m":center_delta, "size_error_m":size_delta,
        "center_hit":hit.get("collider")==root, "outside_clear":outside.is_empty(), "top_error_m":top_error}
