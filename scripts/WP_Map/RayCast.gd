extends RayCast2D

signal found

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if is_colliding():
		var collider = get_collider()
		if collider != null:
			if collider.is_in_group("car"):
				found.emit()
