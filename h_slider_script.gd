extends Control


var min_v:int = 0
var max_v:int = 100
var start_v:int = 0
var nm:String = "Template"

@onready var hsl:HSlider = $VBoxContainer/HSlider
@onready var label_nm = $VBoxContainer/label_name
func _ready() -> void:
	$label_min.text = str(min_v)
	$label_max.text = str(max_v)
	$VBoxContainer/label_name.text = nm
	$VBoxContainer/label_value.text = str(start_v)
	pass
	
func load_parameters()-> void:
	$label_min.text = str(hsl.min_value)
	$label_max.text = str(hsl.max_value)
	$VBoxContainer/label_value.text = str(hsl.value)

func _process(delta: float) -> void:
	pass


func _on_h_slider_value_changed(value: float) -> void:
	$VBoxContainer/label_value.text = str(int(value))
