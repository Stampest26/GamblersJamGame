extends Node2D


@export var HandHeldObject := "None" #What the player is holding in with every first letter Capital and no spaces
@export var ObjectSprite : Sprite2D
@export var Cursor : Node2D
@export var cursorSens := 100.0


var mouse_direction := Vector2.ZERO

func _input(event):
	if event is InputEventMouseMotion:
		mouse_direction = event.relative
		
func _process(delta: float) -> void:
	var direction = mouse_direction
	if !direction.is_zero_approx():
		Cursor.global_position += direction * cursorSens
		if global_position.distance_to(Cursor.global_position) > 3:
			Cursor.global_positionposition = lerp(Cursor.global_position, position, 0)
	
	if Input.is_action_just_pressed("Click"):
		pass
