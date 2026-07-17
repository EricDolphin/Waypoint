extends CharacterBody2D


func _ready():
	hide()

func _process(delta):
	if Input.is_action_just_pressed("l_click"):
		show()
		set_waypoint()
	if Input.is_action_just_pressed("r_click"):
		hide()

	
func set_waypoint():
	self.position = get_global_mouse_position()
	

func _on_car_nav_ended():
	hide()
