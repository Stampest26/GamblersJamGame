extends Node2D

@export var WaterLevel := 0
@export var ItemName := "Rose"

func ChangeWaterLevel(difference : int):
	if WaterLevel == 0 and difference > 0:
		$Timer.start()
	WaterLevel += difference
	if WaterLevel < -3:
		print("GameOver")
	WaterLevel = clampf(WaterLevel,-3,0)
	$Roses.frame = WaterLevel * -1

func _on_timer_timeout() -> void:
	ChangeWaterLevel(-1)
