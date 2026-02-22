extends Node3D

@export var fire_rate: float = 14.0
@export var recoil: float = 0.05
@export var weapon_mesh: Node3D

@onready var cooldown_timer: Timer = $CooldownTimer
@onready var weapon_start_position: Vector3 = self.weapon_mesh.position
@onready var ray_cast_3d: RayCast3D = $RayCast3D

func _process(delta: float) -> void:
	if Input.is_action_pressed("fire"):
		self.shoot()

	self.weapon_mesh.position = self.weapon_mesh.position.lerp(self.weapon_start_position, delta * 10.0)

func shoot() -> void:
	if self.cooldown_timer.is_stopped():
		self.cooldown_timer.start(1.0 / self.fire_rate)
		self.weapon_mesh.position.z += recoil
		print(self.ray_cast_3d.get_collider())
