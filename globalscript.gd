extends Node

var pos1 = null
var pos2 = null
var selected_point = null
# Called when the node enters the scene tree for the first time.


func _ready() -> void:
	#logging_print("info", "Trying")
	#logging_print("warning", "smth wrong but all good")
	#logging_print("error", "O MY GOODD")
	#logging_print("", "hihi")
	#logging_print("info", "")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func logging_print(type: String, message: String) -> void:
	if message == "":
		message = " No message"

	var s = Time.get_datetime_string_from_system(false, true)
	if type == "info":
		print(s + " INFO " + message)
	elif type == "warning":
		push_warning(s + " WARNING " + message)
	elif type == "error":
		push_error(s + " ERROR " + message)
	else:
		push_error(s + " TYPE NOT DEFINE " + message)
	
		
	
