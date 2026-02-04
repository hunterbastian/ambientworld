extends Area3D

@export var target_scene := ""
@export var label := ""

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if body is CharacterBody3D:
		_go()

func interact() -> void:
	_go()

func _go() -> void:
	if target_scene == "":
		return
	GameState.current_scene = target_scene
	GameState.save_game()
	get_tree().change_scene_to_file(target_scene)
