extends CharacterBody2D

@export var speed = 75
@export var state = "ROAM"
@export var waypoint: Node2D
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

signal nav_ended
signal speed_changed

var rng = 0
var target
var dist
var gas = 100
var cooldownSt = 0
var speed_lock = 0
var pres_speed

var map_nodes = ['map_node1', 'map_node2', 'map_node3', 'map_node4', 'map_node5', 
				'map_node6', 'map_node7', 'map_node8', 'map_node9', 'map_node10']

func _ready():
	makepath()

func _physics_process(delta: float) -> void:
	if nav_agent.distance_to_target() >= 1:
		var dir = to_local(nav_agent.get_next_path_position()).normalized()
		velocity = dir * speed
		move_and_slide()
	else:
		pass
		
	if gas == 0:
		speed = 0
	elif gas != 0:
		if speed_lock == 0:
			if Input.is_action_just_pressed("one"):
				speed = 50
				speed_changed.emit(speed)
				speed_lock = 1
				$SpeedLock.start()
			if Input.is_action_just_pressed("two"):
				speed = 75
				speed_changed.emit(speed)
				speed_lock = 1
				$SpeedLock.start()
			if Input.is_action_just_pressed("three"):
				speed = 100
				speed_changed.emit(speed)
				speed_lock = 1
				$SpeedLock.start()
		else:
			pass
	
func _process(delta):
	if Input.is_action_just_pressed("r_click"):
		if state == "TRACK":
			nav_agent.target_position = global_position
			speed_changed.emit(0)
			$Cooldown.start()
		else:
			pass
	if Input.is_action_just_pressed("l_click"):
		state = "TRACK"
		speed_changed.emit(speed)
		$Cooldown.stop()
		makepath()
	if state == "TRACK" && nav_agent.distance_to_target() <= 10:
		nav_ended.emit()

	
func makepath() -> void:
	if state == "TRACK":
		nav_agent.target_position = get_global_mouse_position()
	elif state == "ROAM":
		rng = randi_range(0,9)
		target = map_nodes[rng]
		nav_agent.target_position = get(target).global_position
		if nav_agent.distance_to_target() <= 10:
			makepath()



func _on_newpath_timeout():
	dist = nav_agent.distance_to_target()
	if dist <= 15 && cooldownSt == 0:
		pres_speed = speed
		cooldownSt = 1
		speed_changed.emit(0)
		$Cooldown.start()
	else:
		pass


func _on_progress_bar_empty():
	gas = 0
	speed_changed.emit(speed)


func _on_progress_bar_filled():
	gas = 100
	speed = 75
	speed_changed.emit(speed)
	makepath()


func _on_cooldown_timeout():
	print("Done")
	state = "ROAM"
	speed_changed.emit(pres_speed)
	makepath()
	cooldownSt = 0


func _on_speed_lock_timeout():
	speed_lock = 0
