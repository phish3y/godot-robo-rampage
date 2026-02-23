extends Node
class_name AmmoHandler

@export var ammo_label: Label

enum ammo_type {
	BULLET,
	SMALL_BULLET
}

var ammo_storage: Dictionary = {
	ammo_type.BULLET: 10,
	ammo_type.SMALL_BULLET: 60
}

func has_ammo(type: ammo_type) -> bool:
	return self.ammo_storage[type] > 0

func use_ammo(type: ammo_type) -> void:
	if self.has_ammo(type):
		self.ammo_storage[type] -= 1
		self.update_ammo_label(type)

func update_ammo_label(type: ammo_type) -> void:
	self.ammo_label.text = str(self.ammo_storage[type])

func add_ammo(type: ammo_type, amount: int) -> void:
	self.ammo_storage[type] += amount
	self.update_ammo_label(type)
