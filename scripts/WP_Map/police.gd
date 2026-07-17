extends CharacterBody2D

@export var speed = 60
@export var state = "ROAM"
@export var car : Node2D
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

@onready var nav_agent := $NavigationAgent2D as NavigationAgent2D

signal caught
signal status_update

var rng = 0
var target
var dist
var sight
var start_pos = 0
var start_node

var map_nodes = ['map_node1', 'map_node2', 'map_node3', 'map_node4', 'map_node5', 
				'map_node6', 'map_node7', 'map_node8', 'map_node9', 'map_node10']



func _ready():
	hide()

func _physics_process(delta: float) -> void:
	if nav_agent.distance_to_target() >= 1:
		var dir = to_local(nav_agent.get_next_path_position()).normalized()
		velocity = dir * speed
		move_and_slide()
	else:
		pass
	
func _process(delta):
	pass
	
func makepath() -> void:
	if state == "ROAM":
		rng = randi_range(0,9)
		target = map_nodes[rng]
		nav_agent.target_position = get(target).global_position
		if nav_agent.distance_to_target() <= 10:
			makepath()
	elif state == "HUNT":
		if car != null:
			nav_agent.target_position = car.global_position
		else:
			state = "ROAM"

func _on_start_timer_timeout():
	rng = randi_range(0,9)
	start_node = map_nodes[rng]
	var diff = get(start_node).global_position - car.global_position
	diff = pow(diff.x, 2) + pow(diff.y, 2)
	diff = sqrt(diff)
	
	if diff >= 200:
		position = get(start_node).global_position
		show()
		makepath()
		$Search.start()
	elif diff < 200:
		_on_start_timer_timeout()

func _on_search_timeout():
	if nav_agent.distance_to_target() <= 10:
		makepath()
	else:
		pass

func _on_ray_cast_found():
	if state == "ROAM":
		state = "HUNT"
		speed = 85
		status_update.emit(state)
		makepath()
	else:
		pass
	$SightTracker.start()
	
func _on_sight_tracker_timeout():
	$SightTracker.stop()
	state = "ROAM"
	makepath()
	speed = 60
	status_update.emit(state)


func _on_area_2d_body_entered(body):
	if body.is_in_group("car"):
		caught.emit()
		if body != null:
			body.queue_free()
			speed = 60
			state = "ROAM"




