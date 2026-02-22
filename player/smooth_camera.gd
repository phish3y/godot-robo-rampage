extends Camera3D

#@export var speed: float = 44.0
#
#func _physics_process(delta: float) -> void:
	#self.global_transform = self.global_transform.interpolate_with(
		#self.get_parent().global_transform, clamp(delta * speed, 0.0, 1.0)
	#)
	#self.global_position = self.get_parent().global_position
