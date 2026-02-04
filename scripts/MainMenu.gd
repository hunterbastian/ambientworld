extends Node

@onready var start_button: Button = $"../Start"

func _ready() -> void:
	start_button.pressed.connect(_on_start)

func _on_start() -> void:
	var target := GameState.current_scene
	if target == "":
		target = "res://scenes/City.tscn"
	get_tree().change_scene_to_file(target)
