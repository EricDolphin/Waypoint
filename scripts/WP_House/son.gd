extends CharacterBody2D



func _physics_process(delta):
	pass





func _on_area_2d_area_entered(area):
	$Animation.play("in_range")


func _on_area_2d_area_exited(area):
	pass # Replace with function body.
