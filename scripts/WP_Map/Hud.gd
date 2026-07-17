extends CanvasLayer

var time = 12
var dest = 0
signal empty
signal filled
signal change

# Called when the node enters the scene tree for the first time.
func _ready():
	$Caught.hide()
	$Night_End.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass



func _on_time_track_timeout():
	if time == 12:
		time = 1
	elif time == 5:
		time += 1
		$NightEnd.start()
		$Night_End.show()
	else:
		time += 1
	$Time.text = (str(time) + " A.M")


func _on_objective_dest_reached():
	dest += 1
	$Destinations.text = ("Destinations Reached: " + str(dest))


func _on_car_speed_changed(speed):
	$Speed.text = ("Speed: " + str(speed))
	change.emit(speed)


func _on_police_status_update(state):
	$Status.text = "Status: " + state


func _on_police_caught():
	$Restart.start()
	$Caught.show()


func _on_restart_timeout():
	get_tree().reload_current_scene()


func _on_progress_bar_empty():
	empty.emit()


func _on_progress_bar_filled():
	filled.emit()

func _on_button_pressed():
	SceneTransition.change_scene("res://scenes/WP_House/room.tscn")


func _on_night_end_timeout():
	SceneTransition.change_scene("res://scenes/WP_House/room.tscn")
