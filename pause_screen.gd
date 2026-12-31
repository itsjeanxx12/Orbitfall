extends Control
@export var spaceship: Spaceship
@export var flight_hud: Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_main_menu_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main_menu.tscn") 


func _on_resume_button_pressed() -> void:
	get_tree().paused = false
	self.hide()
	flight_hud.show()
	
func _input(event):
	if event.is_action_pressed("ui_cancel"):
		if spaceship.health <=0:
			return
		get_tree().paused = not get_tree().paused
		visible = get_tree().paused
		flight_hud.visible = not get_tree().paused


func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
