extends RigidBody2D

@export var thrust_force: float = 300.0
@export var rotation_speed: float = 3000.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	preload("res://assets/spaceship.png")
	preload("res://assets/spaceship_thrust.png")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("thrust"):
		apply_central_force(Vector2.UP.rotated(rotation) * thrust_force)
	if Input.is_action_pressed("reverse_thrust"):
		apply_central_force(Vector2.DOWN.rotated(rotation) * thrust_force)
	if Input.is_action_pressed("rotate_left"):
		apply_torque(-(rotation_speed))
	if Input.is_action_pressed("rotate_right"):
		apply_torque(rotation_speed)
