extends Node3D

@export var max_distance := 3.0
@onready var camera: Camera3D = get_parent() as Camera3D

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		try_interact()

func try_interact() -> void:
	if camera == null:
		return
	var space := get_world_3d().direct_space_state
	var from := camera.global_transform.origin
	var to := from + -camera.global_transform.basis.z * max_distance
	var query := PhysicsRayQueryParameters3D.create(from, to)
	query.collide_with_areas = true
	query.collide_with_bodies = true
	var hit := space.intersect_ray(query)
	if hit.has("collider"):
		var node := hit["collider"]
		if node.has_method("interact"):
			node.interact()
