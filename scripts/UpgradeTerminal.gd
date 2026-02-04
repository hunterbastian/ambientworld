extends Node3D

@export var upgrade_db: UpgradeDB
@export var upgrade_spawns: Node3D

@onready var prompt: Label3D = $Prompt

var _index := 0

func _ready() -> void:
	_refresh_prompt()
	GameState.upgrades_changed.connect(_refresh_prompt)
	_spawn_unlocked()

func interact() -> void:
	_apply_next_upgrade()

func _apply_next_upgrade() -> void:
	if upgrade_db == null:
		return
	var upgrades := upgrade_db.upgrades
	if upgrades.is_empty():
		return
	var attempts := 0
	while attempts < upgrades.size():
		var u := upgrades[_index]
		_index = (_index + 1) % upgrades.size()
		attempts += 1
		var id := u.get("id", "")
		var required := u.get("required_collectible_id", "")
		if GameState.is_upgrade_unlocked(id):
			continue
		if required != "" and not GameState.has_collectible(required):
			continue
		GameState.unlock_upgrade(id)
		_spawn_upgrade(u)
		_refresh_prompt()
		return

func _spawn_upgrade(u: Dictionary) -> void:
	if upgrade_spawns == null:
		return
	var scene_path := u.get("scene_path", "")
	if scene_path == "":
		return
	var packed := load(scene_path)
	if packed == null:
		return
	var inst := packed.instantiate()
	upgrade_spawns.add_child(inst)

func _spawn_unlocked() -> void:
	if upgrade_db == null or upgrade_spawns == null:
		return
	for u in upgrade_db.upgrades:
		var id := u.get("id", "")
		if id != "" and GameState.is_upgrade_unlocked(id):
			_spawn_upgrade(u)

func _refresh_prompt() -> void:
	if prompt == null:
		return
	if upgrade_db == null or upgrade_db.upgrades.is_empty():
		prompt.text = "No upgrades"
		return
	prompt.text = "Press E to upgrade"
