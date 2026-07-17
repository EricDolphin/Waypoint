extends Area2D

signal entered
signal exited

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_body_entered(body):
	entered.emit()
	if overlaps_body(body) == true:
		$AnimationPlayer.play("in_range")
		await $AnimationPlayer.animation_finished
		_on_body_entered(body)
	else:
		pass
	


func _on_body_exited(body):
	exited.emit()
	$AnimationPlayer.stop()
