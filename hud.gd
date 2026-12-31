extends CanvasLayer

@export var spaceship: RigidBody2D
@export var earth: StaticBody2D
@onready var velocity_label: Label = $Control/VelocityLabel
@onready var altitude_label: Label = $Control/AltitudeLabel
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var gravity_direction = earth.global_position - spaceship.global_position
	var speed = spaceship.linear_velocity.length()
	velocity_label.text = "VEL: %.1f px/s" % speed
	var altitude = maxf(gravity_direction.length(),100.0) - 100
	altitude_label.text = "Altitude: %.1f px" % altitude
