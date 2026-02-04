extends Area3D

@export var collectible_id := ""

func _ready() -> void:
	if collectible_id != "" and GameState.has_collectible(collectible_id):
		queue_free()
		return
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if body is CharacterBody3D:
		collect()

func interact() -> void:
	collect()

func collect() -> void:
	if collectible_id == "":
		return
	GameState.add_collectible(collectible_id)
	queue_free()
