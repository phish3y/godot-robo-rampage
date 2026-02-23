extends CharacterBody3D
class_name Enemy

const SPEED = 5.0

@export var max_hitpoints: int = 100
@export var attack_range: float = 1.5
@export var attack_damage: int = 20

@onready var navigation_agent_3d: NavigationAgent3D = $NavigationAgent3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var player: Player
var provoked: bool = false
var aggro_range: float = 12.0
var hitpoints: int = self.max_hitpoints:
	set(h):
		hitpoints = h
		if hitpoints <= 0:
			self.queue_free()
		self.provoked = true

func _ready() -> void:
	player = self.get_tree().get_first_node_in_group("player") as Player

func _process(_delta: float) -> void:
	if self.provoked:
		self.navigation_agent_3d.target_position = self.player.global_position

func _physics_process(delta: float) -> void:
	# Add the gravity
	if not self.is_on_floor():
		self.velocity += self.get_gravity() * delta

	var distance = self.global_position.distance_to(self.player.global_position)
	if distance <= aggro_range:
		self.provoked = true
	else:
		self.provoked = false
	
	if self.provoked and distance <= self.attack_range:
		self.animation_player.play("attack")
		
	var direction = self.global_position.direction_to(
		self.navigation_agent_3d.get_next_path_position()
	)	
	if direction:
		self.look_at_target(direction)
		self.velocity.x = direction.x * self.SPEED
		self.velocity.z = direction.z * self.SPEED
	else:
		self.velocity.x = move_toward(self.velocity.x, 0, self.SPEED)
		self.velocity.z = move_toward(self.velocity.z, 0, self.SPEED)
	
	self.move_and_slide()

func look_at_target(direction: Vector3) -> void:
	var adjusted_direction = direction
	adjusted_direction.y = 0
	self.look_at(self.global_position + adjusted_direction, Vector3.UP, true)

# keyframed in attack animation
func attack() -> void:
	self.player.hitpoints -= self.attack_damage
