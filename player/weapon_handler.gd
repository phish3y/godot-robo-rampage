extends Node3D

@export var smg: HitscanWeapon
@export var rifle: HitscanWeapon

func _ready() -> void:
	self.equip(smg)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_1"):
		self.equip(self.smg)
	if event.is_action_pressed("weapon_2"):
		self.equip(self.rifle)
	if event.is_action_pressed("next_weapon"):
		self.next_weapon()
	if event.is_action_pressed("last_weapon"):
		self.last_weapon()
	
func equip(active_weapon: HitscanWeapon) -> void:
	for child in self.get_children():
		if child is HitscanWeapon:
			if child == active_weapon:
				child.visible = true
				child.set_process(true)
				child.ammo_handler.update_ammo_label(child.ammo_type)
			else:
				child.visible = false
				child.set_process(false)

func next_weapon() -> void:
	var next_child = self.get_child(
		wrapi(self.get_current_index() + 1, 0, self.get_child_count())
	)
	
	if next_child is HitscanWeapon:
		self.equip(next_child)
	
func last_weapon() -> void:
	var next_child = self.get_child(
		wrapi(self.get_current_index() - 1, 0, self.get_child_count())
	)
	
	if next_child is HitscanWeapon:
		self.equip(next_child)

func get_current_index() -> int:
	for i in self.get_child_count():
		var child = self.get_child(i)
		if child is HitscanWeapon:
			if child.visible:
				return i
	
	return 0
