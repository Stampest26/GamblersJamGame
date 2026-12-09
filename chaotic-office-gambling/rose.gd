extends Node2D

@export var WaterLevel := 0

func ChangeWaterLevel(difference : int):
	WaterLevel += difference if WaterLevel + difference < 1 else 0
	if WaterLevel < -3:
		pass #GameOver
	$Roses.frame = WaterLevel * -1

func _on_timer_timeout() -> void:
	ChangeWaterLevel(-1)
