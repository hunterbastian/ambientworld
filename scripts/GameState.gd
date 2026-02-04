extends Node

var inventory: Array[String] = []
var upgrades_unlocked: Array[String] = []
var current_scene: String = "res://scenes/City.tscn"

const SAVE_PATH := "user://save.cfg"

signal inventory_changed
signal upgrades_changed

func _ready() -> void:
	load_game()

func add_collectible(id: String) -> void:
	if id == "":
		return
	if not inventory.has(id):
		inventory.append(id)
		inventory_changed.emit()
		save_game()

func has_collectible(id: String) -> bool:
	return inventory.has(id)

func unlock_upgrade(id: String) -> void:
	if id == "":
		return
	if not upgrades_unlocked.has(id):
		upgrades_unlocked.append(id)
		upgrades_changed.emit()
		save_game()

func is_upgrade_unlocked(id: String) -> bool:
	return upgrades_unlocked.has(id)

func save_game() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("progress", "collectibles", inventory)
	cfg.set_value("progress", "upgrades", upgrades_unlocked)
	cfg.set_value("progress", "current_scene", current_scene)
	cfg.save(SAVE_PATH)

func load_game() -> void:
	var cfg := ConfigFile.new()
	var err := cfg.load(SAVE_PATH)
	if err != OK:
		return
	inventory = cfg.get_value("progress", "collectibles", [])
	upgrades_unlocked = cfg.get_value("progress", "upgrades", [])
	current_scene = cfg.get_value("progress", "current_scene", current_scene)
