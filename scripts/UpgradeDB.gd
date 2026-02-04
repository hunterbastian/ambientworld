extends Resource
class_name UpgradeDB

@export var upgrades: Array[Dictionary] = []

func get_upgrade(id: String) -> Dictionary:
	for u in upgrades:
		if u.get("id", "") == id:
			return u
	return {}
