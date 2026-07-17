extends Sprite2D

@export var map_node1: Node2D
@export var map_node2: Node2D
@export var map_node3: Node2D
@export var map_node4: Node2D
@export var map_node5: Node2D
@export var map_node6: Node2D
@export var map_node7: Node2D
@export var map_node8: Node2D
@export var map_node9: Node2D
@export var map_node10: Node2D

var map_nodes = ['map_node1', 'map_node2', 'map_node3', 'map_node4', 'map_node5', 
				'map_node6', 'map_node7', 'map_node8', 'map_node9', 'map_node10']

signal dest_reached
@onready var start_location = position

# Called when the node enters the scene tree for the first time.
func _ready():
	hide()
	$Area2D/CollisionShape2D.disabled = true
	$Move.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _move():
	var rng = randi_range(0,9)
	position = get(map_nodes[rng]).global_position
	show()
	$Area2D/CollisionShape2D.disabled = false

func _on_area_2d_body_entered(body):
	if body.is_in_group("car"):
		$Area2D/CollisionShape2D.disabled = true
		position = start_location
		dest_reached.emit()
		hide()
		$Move.start()
	else:
		pass


func _on_move_timeout():
	_move()

