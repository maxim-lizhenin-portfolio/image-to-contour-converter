extends Node2D

@onready var but:Button = $Button
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	but.button_down.connect(aboba)
	pass # Replace with function body.

func aboba():
	var v1 = Vector2(1280, 720)
	var v2 = Vector2(1152, 648)
	var v3 = Vector2(100, 100)
	
	var v4 = v2.lerp(v3, 0.1)
	print(v4)
	var v5 = v2 * 0.9
	print(v5)
	
	var ma = v5.max_axis_index()
	print(ma)
	print(v1/v3)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
