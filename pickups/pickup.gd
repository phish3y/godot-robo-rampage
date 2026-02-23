extends Area3D

@export var ammo_type: AmmoHandler.ammo_type
@export var amount: int = 20

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		self.queue_free()
		var player: Player = body as Player
		player.ammo_handler.add_ammo(self.ammo_type, self.amount)
		
