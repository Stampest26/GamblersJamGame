extends Area2D

#SCRIPT IS HEAVILY UNFINISHED DO NOT TOUCH

@export var openDoorTexture : Texture
@export var closedDoorTexture : Texture
@export var DoorSprite :Sprite2D
var doorOpen : bool

func _on_door_event_timeout() -> void:
	if randf() > 0.33: #1/3 Odds
		#Employee
		pass
	elif randf() > 0.33: 
		#Boss
		pass
	else:
		#Nothing
		pass

func change_door_state(willOpen : bool):
	if willOpen:
		if !doorOpen:
			doorOpen = true
			DoorSprite.texture = openDoorTexture
			
