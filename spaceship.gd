extends RigidBody2D

@export var thrust_force: float = 300.0
@export var rotation_speed: float = 3000.0
const SPACESHIP_NORM = preload("res://assets/spaceship.png")
const SPACESHIP_THRUST = preload("res://assets/spaceship_thrust.png")
@export var planet: Node2D
@export var gravity_strength: float = 800000.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	var gravity_direction = planet.global_position - global_position
	var distance = maxf(gravity_direction.length(),100.0)
	var direction = gravity_direction.normalized()
	var gravity_force = gravity_strength/(distance ** 2)
	if Input.is_action_pressed("thrust"):
		apply_central_force(Vector2.UP.rotated(rotation) * thrust_force)
	if Input.is_action_pressed("reverse_thrust"):
		apply_central_force(Vector2.DOWN.rotated(rotation) * thrust_force)
	if Input.is_action_pressed("rotate_left"):
		$Sprite2D.texture = SPACESHIP_NORM
		apply_torque(-(rotation_speed))
	if Input.is_action_pressed("rotate_right"):
		$Sprite2D.texture = SPACESHIP_NORM
		apply_torque(rotation_speed)
	if Input.is_action_pressed("thrust") || Input.is_action_pressed("reverse_thrust"):
		$Sprite2D.texture = SPACESHIP_THRUST
	else:
		$Sprite2D.texture = SPACESHIP_NORM
	apply_central_force(direction * gravity_force)
	
