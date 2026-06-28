extends Control

var point_scene = preload("res://Scenes/control.tscn")

@onready var camera: Camera2D = $Camera2D
var ln = Line2D.new()

var speed_koef:Vector2 = Vector2(1.0, 1.0)
var scale_koef:int = 1
var sz:Vector2 = Vector2(1000,1000)


var sc_list:Array
var sc_pos:int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var file = FileAccess.open("res://Contours_folder/smth.pnts", FileAccess.READ) # Открываем файл для чтения
	ln.default_color = Color("fb48ff61")
	add_child(ln)
	if file:
		var content = file.get_as_text() # Считываем весь текст
		var data = JSON.parse_string(content)
		var points = data["points"]
		sz = Vector2(data["size"][0], data["size"][1])
		
		$ColorRect2.size = sz + Vector2(40, 40)
		$ColorRect4.size = sz + Vector2(80, 80)
		$ColorRect3.size = sz + Vector2(6000, 6000)
		$ColorRect3.position -= $ColorRect3.size/2
		var normal_points = []
		for i in range(0, len(points)-1, 2):
			normal_points.append([points[i], points[i+1]])
		create_scale_range()
		create_rects(normal_points)
		file.close() # Закрываем файл
	else:
		print("Ошибка открытия файла.")

func create_rects(points):	
	var back_ln = Line2D.new()
	back_ln.default_color = Color("ffffff45")
	for i in range(len(points)):
		var point = point_scene.instantiate()
		
		point.position = Vector2(points[i][0],points[i][1]) * scale_koef
		#point.scale = Vector2(1,1) / camera.scale.normalized()
		add_child(point)
		back_ln.add_point(point.position)
	add_child(back_ln)
	
func create_scale_range():
	#var cur_scale = sz / Vector2(1152, 648)
	#var cur_res = sz
	#var list_resolution = []
#
	#while cur_res[cur_res.min_axis_index()] > 100:
		#list_resolution.append(cur_res)
		#cur_res = cur_res * 0.9
		#block = block - 1
	#print(list_resolution)
	var scale_max_count = 15
	var cur_scale2 = sz / Vector2(1152, 648)
	var list_resolution2 = []
	var cur_res2 = cur_scale2
	var v3 = sz / Vector2(100, 100)
	
	while scale_max_count > 0:
		list_resolution2.append(cur_res2)
		#cur_res2 = cur_res2.lerp(v3, 0.1)
		cur_res2 = cur_res2 / 0.9
		scale_max_count = scale_max_count - 1
	print(len(list_resolution2))
	print(list_resolution2)
	print(cur_scale2)
	sc_list = list_resolution2
	

	
func save_points():
	var file = FileAccess.open("res://save_pudge.txt", FileAccess.WRITE)
	var arr = []
	for i in range(len(ln.points)):
		arr.append(int(ln.points[i][0] / scale_koef))
		arr.append(int(ln.points[i][1] / scale_koef))
	var jsn = {"points": arr}
	print(jsn)
	
	file.store_line(JSON.stringify(jsn))
	file.close()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var input_direction = Input.get_vector("a", "d", "w", "s")
	
	var nw_pos = camera.position + input_direction * speed_koef * 20
	
	if nw_pos[0] > 0 and nw_pos[1] > 0 and nw_pos[0] < sz[0] and nw_pos[1] < sz[1]:
		camera.position = nw_pos

	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("mouse_left_click") and globalscript.selected_point != null:
		ln.add_point(globalscript.selected_point.position)
	if event.is_action_pressed("mouse_right_click") and ln.get_point_count() > 0:
		ln.remove_point(ln.get_point_count()-1)
		
		#if globalscript.pos1 == null:
			#globalscript.pos1 = globalscript.selected_point.position
		#else:
			#if globalscript.pos2 == null:
				#globalscript.pos2 = globalscript.selected_point.position
				#ln.add_point(globalscript.pos1)
				#ln.add_point(globalscript.pos2)
				#globalscript.pos1 = null
				#globalscript.pos2 = null
			#else:
				#print("НЕВАЗМОЖНА")
	if event.is_action_pressed("scroll_down"):
		if sc_pos == 0:
			return
		sc_pos = sc_pos - 1
		camera.zoom = sc_list[sc_pos]
		speed_koef = Vector2(1,1) / sc_list[sc_pos]
	if event.is_action_pressed("scroll_up"):
		if sc_pos == len(sc_list) - 1:
			return
		sc_pos = sc_pos + 1
		camera.zoom = sc_list[sc_pos]
		speed_koef = Vector2(1,1)  / sc_list[sc_pos]
	
			
	#if event.is_action_pressed("scroll_down") and $Camera2D.zoom.x > 1:
		#$Camera2D.zoom.x -= 1
		#$Camera2D.zoom.y -= 1
		#speed_koef = speed_koef * 2
	#if event.is_action_pressed("scroll_down") and $Camera2D.zoom.x == 1:
		#
		#$Camera2D.zoom.x = 0.1
		#$Camera2D.zoom.y = 0.1
		#speed_koef = speed_koef * 2
	#if event.is_action_pressed("scroll_down") and $Camera2D.zoom.x == 0.1:
		#speed_koef = 2
	#if event.is_action_pressed("scroll_up"):
		#$Camera2D.zoom.x += 1
		#$Camera2D.zoom.y += 1
		#speed_koef = speed_koef / 2
	if event.is_action_pressed("enter"):
		save_points()
		
