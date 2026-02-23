extends CharacterBody3D
class_name Player

const SPEED = 5.0

@export var jump_height: float = 1.0
@export var fall_multiplier: float = 2.5
@export var max_hitpoints: int = 100
@export var aim_multiplier: float = 0.6

@onready var camera_pivot: Node3D = $CameraPivot
@onready var damage_animation_player: AnimationPlayer = $DamageTexture/DamageAnimationPlayer
@onready var game_over_menu: GameOverMenu = $GameOverMenu
@onready var ammo_handler: AmmoHandler = %AmmoHandler
@onready var smooth_camera: Camera3D = %SmoothCamera
@onready var smooth_start_fov: float = self.smooth_camera.fov
@onready var weapon_camera: Camera3D = $SubViewportContainer/SubViewport/WeaponCamera
@onready var weapon_start_fov: float = self.weapon_camera.fov

var mouse_motion: Vector2
var hitpoints: int = self.max_hitpoints:
	set(h):
		if h < hitpoints:
			self.damage_animation_player.stop(false)
			self.damage_animation_player.play("take_damage")
		hitpoints = h
		if hitpoints <= 0:
			self.game_over_menu.game_over()
			
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _process(delta: float) -> void:
	if Input.is_action_pressed("aim"):
		self.smooth_camera.fov = lerp(
			self.smooth_camera.fov, 
			self.smooth_start_fov * self.aim_multiplier, 
			delta * 20.0
		)
		self.weapon_camera.fov = lerp(
			self.weapon_camera.fov,
			self.weapon_start_fov * self.aim_multiplier,
			delta * 20.0,
		)
	else:
		self.smooth_camera.fov = lerp(self.smooth_camera.fov, self.smooth_start_fov, delta * 30.0)
		self.weapon_camera.fov = lerp(self.weapon_camera.fov, self.weapon_start_fov, delta * 30.0)
		
func _physics_process(delta: float) -> void:
	# Look aroundw 
	self.mouse_motion = handle_camera_rotation(self.mouse_motion)
	
	# Add the gravity
	if not self.is_on_floor():
		if velocity.y >= 0:
			self.velocity += self.get_gravity() * delta
		else:
			# fall faster
			self.velocity += self.get_gravity() * delta * self.fall_multiplier
			
	# Handle jump
	if Input.is_action_just_pressed("jump") and self.is_on_floor():
		self.velocity.y = sqrt(2.0 * self.get_gravity().length()  * self.jump_height)

	# Get the input direction and handle the movement/deceleration
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (self.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		self.velocity.x = direction.x * self.SPEED
		self.velocity.z = direction.z * self.SPEED
		if Input.is_action_pressed("aim"):
			self.velocity.x *= self.aim_multiplier
			self.velocity.z *= self.aim_multiplier
	else:
		self.velocity.x = move_toward(self.velocity.x, 0, self.SPEED)
		self.velocity.z = move_toward(self.velocity.z, 0, self.SPEED)
	
	self.move_and_slide()
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		self.mouse_motion = -event.relative * 0.005 # sensitiviy
		if Input.is_action_pressed("aim"):
			self.mouse_motion *= self.aim_multiplier

	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
func handle_camera_rotation(mm: Vector2) -> Vector2:
	self.rotate_y(mm.x)
	self.camera_pivot.rotate_x(mm.y)
	self.camera_pivot.rotation_degrees.x = clampf(self.camera_pivot.rotation_degrees.x, -90.0, 90.0)
	return Vector2.ZERO
