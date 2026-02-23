extends Node3D
class_name HitscanWeapon

@export var fire_rate: float = 14.0
@export var recoil: float = 0.05
@export var weapon_damage: int = 15
@export var weapon_mesh: Node3D
@export var muzzle_flash: GPUParticles3D
@export var sparks_scene: PackedScene
@export var automatic: bool
@export var ammo_handler: AmmoHandler
@export var ammo_type: AmmoHandler.ammo_type

@onready var cooldown_timer: Timer = $CooldownTimer
@onready var weapon_start_position: Vector3 = self.weapon_mesh.position
@onready var ray_cast_3d: RayCast3D = $RayCast3D

func _process(delta: float) -> void:
	if self.automatic:
		if Input.is_action_pressed("fire"):
			self.shoot()
	else:
		if Input.is_action_just_pressed("fire"):
			self.shoot()
		
	self.weapon_mesh.position = self.weapon_mesh.position.lerp(self.weapon_start_position, delta * 10.0)

func shoot() -> void:
	if self.ammo_handler.has_ammo(self.ammo_type) and self.cooldown_timer.is_stopped():
		self.ammo_handler.use_ammo(ammo_type)
		
		self.muzzle_flash.restart()
		self.cooldown_timer.start(1.0 / self.fire_rate)
		self.weapon_mesh.position.z += recoil
		
		if self.ray_cast_3d.is_colliding():
			var collider = self.ray_cast_3d.get_collider()
			if collider is Enemy:
				collider.hitpoints -= weapon_damage
			var sparks: Sparks = self.sparks_scene.instantiate() as Sparks
			self.add_child(sparks)
			sparks.global_position = self.ray_cast_3d.get_collision_point()
