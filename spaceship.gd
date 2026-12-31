extends RigidBody2D
class_name Spaceship

@export var thrust_force: float = 300.0
@export var rotation_speed: float = 3000.0
const SPACESHIP_NORM = preload("res://assets/spaceship.png")
const SPACESHIP_THRUST = preload("res://assets/spaceship_thrust.png")
@export var planet: Node2D
@export var gravity_strength: float = 800000.0
@export var max_fuel: float = 100.0
@export var fuel: float = 100.0
var fuel_consumption: float = 2.0
@export var max_health: float = 100.0
var health: float = 100.0
var previous_speed: float = 0.0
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
	previous_speed = linear_velocity.length()
	if Input.is_action_pressed("thrust") and fuel > 0:
		apply_central_force(Vector2.UP.rotated(rotation) * thrust_force)
		fuel = maxf(fuel - fuel_consumption * delta, 0.0)
	if Input.is_action_pressed("reverse_thrust") and fuel > 0:
		apply_central_force(Vector2.DOWN.rotated(rotation) * thrust_force)
		fuel = maxf(fuel - fuel_consumption * delta, 0.0)
	if Input.is_action_pressed("rotate_left"):
		$Sprite2D.texture = SPACESHIP_NORM
		apply_torque(-(rotation_speed))
	if Input.is_action_pressed("rotate_right"):
		$Sprite2D.texture = SPACESHIP_NORM
		apply_torque(rotation_speed)
	if (Input.is_action_pressed("thrust") || Input.is_action_pressed("reverse_thrust")) && fuel > 0:
		$Sprite2D.texture = SPACESHIP_THRUST
	else:
		$Sprite2D.texture = SPACESHIP_NORM
	apply_central_force(direction * gravity_force)
	


func _on_body_entered(body: Node) -> void:
	if previous_speed > 200:
		var damage = (previous_speed - 200) * 0.1
		health = maxf(health - damage, 0.0)
