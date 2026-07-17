extends ProgressBar

var speed 

signal empty
signal filled
var was_empty = "FALSE"

# Called when the node enters the scene tree for the first time.
func _ready():
	$EnergyTick.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if value <= 0:
		was_empty = "TRUE"
		value += 3
		$EnergyTick.stop()
		$EnergyTickFast.stop()
		$QuickGain.start()
		empty.emit()
	if value >= 100:
		if was_empty == "TRUE":
			value -= 3
			$QuickGain.stop()
			$EnergyTick.start()
			filled.emit()
			was_empty == "FALSE"
		else:
			pass

	
func _on_energy_tick_fast_timeout():
	value -= 5

func _on_energy_tick_timeout():
	value -= 3
	
func _on_energy_gain_timeout():
	value += 3


func _on_quick_gain_timeout():
	value += 10


func _on_hud_change(speed):
		if speed == 100:
			$EnergyTickFast.start()
			$EnergyTick.stop()
			$EnergyGain.stop()
		elif speed == 75:
			$EnergyTickFast.stop()
			$EnergyTick.start()
			$EnergyGain.stop()
		elif speed == 50:
			$EnergyTickFast.stop()
			$EnergyTick.stop()
			$EnergyGain.start()
		elif speed == 0:
			$EnergyTickFast.stop()
			$EnergyTick.stop()
			$EnergyGain.stop()
