extends Node2D

@export var player_obj : Node2D

var computer_flag = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	$Controls.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("interact"):
		if computer_flag == 1:
			SceneTransition.change_scene("res://scenes/WP_Map/map.tscn")
		else:
			pass

func _on_computer_entered():
	computer_flag = 1

func _on_computer_exited():
	computer_flag = 0


func _on_controls_button_toggled(toggled_on):
	if toggled_on == true:
		$Controls.show()
	else:
		$Controls.hide()
