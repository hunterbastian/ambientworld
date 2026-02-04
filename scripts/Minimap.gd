extends Control

@export var target_path: NodePath
@export var height := 40.0
@export var ortho_size := 28.0

@onready var mini_viewport: SubViewport = $MiniViewport
@onready var camera: Camera3D = $MiniViewport/Camera3D
@onready var map_rect: TextureRect = $MapRect

var _target: Node3D

func _ready() -> void:
	mini_viewport.world_3d = get_viewport().world_3d
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.size = ortho_size
	camera.near = 0.1
	camera.far = 200.0
	map_rect.texture = mini_viewport.get_texture()
	_target = get_node_or_null(target_path)

func _process(_delta: float) -> void:
	if _target == null:
		_target = get_node_or_null(target_path)
		return
	var tpos := _target.global_transform.origin
	camera.global_transform.origin = Vector3(tpos.x, height, tpos.z)
	camera.look_at(Vector3(tpos.x, 0.0, tpos.z), Vector3.UP)
