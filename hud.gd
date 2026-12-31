extends CanvasLayer

@export var spaceship: Spaceship
@export var earth: StaticBody2D
@onready var velocity_label: Label = $Control/FlightHUD/VelocityLabel
@onready var altitude_label: Label = $Control/FlightHUD/AltitudeLabel
@onready var fuel_bar: ProgressBar = $Control/FlightHUD/FuelBar
@onready var health_bar: ProgressBar = $Control/FlightHUD/HealthBar
@onready var fill_style = fuel_bar.get_theme_stylebox("fill") as StyleBoxFlat
@onready var hfill_style = health_bar.get_theme_stylebox("fill") as StyleBoxFlat
@onready var game_over: Control = $Control/GameOver
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fuel_bar.max_value = spaceship.max_fuel
	health_bar.max_value = spaceship.max_health


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	fuel_bar.value = spaceship.fuel
	health_bar.value = spaceship.health
	var gravity_direction = earth.global_position - spaceship.global_position
	var speed = spaceship.linear_velocity.length()
	velocity_label.text = "VEL: %.1f px/s" % speed
	var altitude = maxf(gravity_direction.length(),100.0) - 100
	altitude_label.text = "Altitude: %.1f px" % altitude
	if fuel_bar.value < 20:
		fill_style.bg_color = Color("#EF4444")
	elif fuel_bar.value > 20 && fuel_bar.value < 50:
		fill_style.bg_color = Color("#EAB308")
	else:
		fill_style.bg_color = Color("#F59E0B")
	if health_bar.value < 20:
		hfill_style.bg_color = Color("#EF4444")
	elif health_bar.value > 20 && health_bar.value < 50:
		hfill_style.bg_color = Color("#EAB308")
	else:
		hfill_style.bg_color = Color("#22C55E")
	if spaceship.health <= 0:
		game_over.show()
		get_tree().paused = true
		velocity_label.hide()
		altitude_label.hide()
		fuel_bar.hide()
		health_bar.hide()
		$Control/Label.hide()
		$Control/Label2.hide()
		
	
