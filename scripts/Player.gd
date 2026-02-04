extends CharacterBody3D

@export var speed := 4.0
@export var mouse_sensitivity := 0.002

@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D

var _yaw := 0.0
var _pitch := 0.0

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		_yaw -= event.relative.x * mouse_sensitivity
		_pitch -= event.relative.y * mouse_sensitivity
		_pitch = clamp(_pitch, -1.3, 1.3)
		held_look()
	if event.is_action_pressed("pause"):
		_toggle_pause()

func held_look() -> void:
	rotation.y = _yaw
	head.rotation.x = _pitch

func _physics_process(_delta: float) -> void:
	var input_dir := Vector3.ZERO
	if Input.is_action_pressed("move_forward"):
		input_dir.z -= 1
	if Input.is_action_pressed("move_back"):
		input_dir.z += 1
	if Input.is_action_pressed("move_left"):
		input_dir.x -= 1
	if Input.is_action_pressed("move_right"):
		input_dir.x += 1
	input_dir = input_dir.normalized()

	var direction := (global_transform.basis * Vector3(input_dir.x, 0, input_dir.z)).normalized()
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	velocity.y = -9.8
	move_and_slide()

func _toggle_pause() -> void:
	if get_tree().paused:
		get_tree().paused = false
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	else:
		get_tree().paused = true
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
