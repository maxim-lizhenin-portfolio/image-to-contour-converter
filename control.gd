extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass


func _draw() -> void:
	draw_circle(Vector2(2.5,2.5), 5, Color(1,0,0))
	pass

func _on_color_rect_mouse_entered() -> void:
	globalscript.selected_point = self
	print(self.position)
	$ColorRect.color = Color("00cc7e")
	pass # Replace with function body.


func _on_color_rect_mouse_exited() -> void:
	globalscript.selected_point = null
	$ColorRect.color = Color("ddd784")
	
	pass # Replace with function body.
