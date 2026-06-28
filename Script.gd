extends Control


@onready var processor: ImageChange = $CanvasLayer/ImageChange
@onready var sprite = $CanvasLayer/TextureRect
@onready var camera: Camera2D = $Camera2D

@onready var lineedit = $CanvasLayer2/MarginContainer2/VBoxContainer/LineEdit

@onready var lineedit_openfile = $CanvasLayer2/MarginContainer4/VBoxContainer/LineEdit

@onready var label_imagename = $CanvasLayer2/MarginContainer/HBoxContainer/VBoxContainer/Label
@onready var label_imagesize = $CanvasLayer2/MarginContainer/HBoxContainer/VBoxContainer2/Label2

var buffer_put_to_file:Dictionary
var buffer_lineedit_path
var path_image = ""

var img_size:Vector2 = Vector2(-1, -1)

func _ready():
	pass
	#
	#
	#var img = Image.load_from_file("res://dog.jpg")
	#print(img.get_size()) # тут будут реальные размеры
	#var tex = ImageTexture.create_from_image(img)
	#processor.source_texture = tex

func proc_param_return_as_string() -> String:
	var mes: String = "gaussian kernel = {0}, gaussian sigma = {1}, canny thresh1 = {2}, canny thresh2 = {3}, distance = {4}".format([processor.gaussian_kernel, processor.gaussian_sigma, processor.canny_thresh1, processor.canny_thresh2, processor.distance])
	return mes

func change():
	globalscript.logging_print("info", "Change with parameters: " + proc_param_return_as_string())
	processor.process_image()
	# берём результат
	var tex = processor.get_output_texture()
	
	if tex:
		sprite.texture = tex		


func _process(_delta):
	#print(get_viewport_rect())
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("enter"):
		change()
				


func _on_v_slider_value_changed(value: float) -> void:
	processor.gaussian_kernel = int(value)
	change()


func _on_v_slider_2_value_changed(value: float) -> void:
	processor.gaussian_sigma = int(value)
	change()


func _on_v_slider_3_value_changed(value: float) -> void:
	processor.canny_thresh1 = int(value)
	change()


func _on_v_slider_4_value_changed(value: float) -> void:
	processor.canny_thresh2 = int(value)
	change()


func _on_v_slider_5_value_changed(value: float) -> void:
	processor.distance = int(value)

func change_editable_sliders(can_edit:bool) -> void:
	$CanvasLayer2/MarginContainer3/VBoxContainer2/VBoxContainer/HBoxContainer/HSlider.editable = can_edit
	$CanvasLayer2/MarginContainer3/VBoxContainer2/VBoxContainer2/HBoxContainer/HSlider.editable = can_edit
	$CanvasLayer2/MarginContainer3/VBoxContainer2/VBoxContainer3/HBoxContainer/HSlider.editable = can_edit
	$CanvasLayer2/MarginContainer3/VBoxContainer2/VBoxContainer4/HBoxContainer/HSlider.editable = can_edit
	$CanvasLayer2/MarginContainer3/VBoxContainer2/VBoxContainer5/HBoxContainer/HSlider.editable = can_edit
	var tp: String
	if can_edit == false:
		tp = "false"
	else:
		tp = "true"
	globalscript.logging_print("info", "Changing editable to " + tp)


func _on_button_2_button_down() -> void:
	globalscript.logging_print("info", "Try to save .pnts with parameters: " + proc_param_return_as_string())
	#print("No contour ", len(processor.contours))
	processor.create_contour()
	#print("Create contour ", len(processor.contours))
	processor.filter_close_points()
	#print("Filter close points ", 	len(processor.contours))
	
	var arr = []
	for i in range(len(processor.contours)):
		arr.append(int(processor.contours[i][0]))
		arr.append(int(processor.contours[i][1]))
	buffer_put_to_file = {"points": arr,
	"size": [img_size[0], img_size[1]]
	}
	
	
	if lineedit.text == "":
		var dttm = Time.get_datetime_dict_from_system()
		buffer_lineedit_path =  "{0}-{1}-{2}-{3}-{4}-{5}-{6}".format([dttm["year"], dttm["month"], dttm["day"], dttm["weekday"], dttm["hour"], dttm["minute"], dttm["second"]])
		
	else:
		buffer_lineedit_path = lineedit.text
		lineedit.text = ""
	
	buffer_lineedit_path = buffer_lineedit_path	 + ".pnts"
	if FileAccess.file_exists("Contours_folder/" + buffer_lineedit_path):
		lineedit.placeholder_text = "Такой файл уже существует. Перезаписать?"
		change_editable_sliders(false)
		$CanvasLayer2/MarginContainer2/VBoxContainer/Button2.visible = false
		$CanvasLayer2/MarginContainer2/VBoxContainer/HBoxContainer.visible = true
		return
	_on_button_button_down()



func _on_h_slider_value_changed(value: float) -> void:
	$CanvasLayer2/MarginContainer3/VBoxContainer2/VBoxContainer/Label2.text = str(int(value))
	processor.gaussian_kernel = int(value)
	change()


func _on_h_slider2_value_changed(value: float) -> void:
	$CanvasLayer2/MarginContainer3/VBoxContainer2/VBoxContainer2/Label2.text = str(int(value))
	processor.gaussian_sigma = int(value)
	change()


func _on_h_slider3_value_changed(value: float) -> void:
	$CanvasLayer2/MarginContainer3/VBoxContainer2/VBoxContainer3/Label2.text = str(int(value))
	processor.canny_thresh1 = int(value)
	change()


func _on_h_slider4_value_changed(value: float) -> void:
	$CanvasLayer2/MarginContainer3/VBoxContainer2/VBoxContainer4/Label2.text = str(int(value))
	processor.canny_thresh2 = int(value)
	change()


func _on_h_slider5_value_changed(value: float) -> void:
	$CanvasLayer2/MarginContainer3/VBoxContainer2/VBoxContainer5/Label2.text = str(int(value))
	processor.distance = int(value)


func _on_button_button_down() -> void:
	var flag = false
	if FileAccess.file_exists("Contours_folder/" + buffer_lineedit_path):
		flag = true
	var file = FileAccess.open("Contours_folder/" + buffer_lineedit_path, FileAccess.WRITE)
	file.store_line(JSON.stringify(buffer_put_to_file))
	file.close()
	if flag == true:
		globalscript.logging_print("info", "File {0} has been overwritten".format(["Contours_folder/" + buffer_lineedit_path]))
	change_editable_sliders(true)
	$CanvasLayer2/MarginContainer2/VBoxContainer/Button2.visible = true
	$CanvasLayer2/MarginContainer2/VBoxContainer/HBoxContainer.visible = false
	lineedit.placeholder_text = "Сохранение выполнено успешно"
	globalscript.logging_print("info", "Successful saving Contours_folder/" + buffer_lineedit_path + " with parameters: " + proc_param_return_as_string())
	buffer_put_to_file = {}
	buffer_lineedit_path = ""
	


func _on_button_3_button_down() -> void:
	change_editable_sliders(true)
	$CanvasLayer2/MarginContainer2/VBoxContainer/Button2.visible = true
	$CanvasLayer2/MarginContainer2/VBoxContainer/HBoxContainer.visible = false
	lineedit.text = buffer_lineedit_path


func load_image():
	var img = Image.load_from_file("Image_folder/" + path_image)
	img_size = img.get_size()
	print(img_size) # тут будут реальные размеры
	var tex = ImageTexture.create_from_image(img)
	$CanvasLayer/TextureRect.texture = tex
	processor.source_texture = tex
	label_imagename.text = path_image
	label_imagesize.text = str(img_size[0]) + "x" + str(img_size[1])
	
	$CanvasLayer2/MarginContainer2/VBoxContainer/LineEdit.editable = true
	$CanvasLayer2/MarginContainer2/VBoxContainer/Button2.disabled = false
	globalscript.logging_print("info", "File {0} with permission {1} uploaded successfully".format(["Image_folder/" + path_image, img_size]))
	

func _on_button_open_file_button_down() -> void:
	if lineedit_openfile.text == "":
		lineedit_openfile.placeholder_text = "Введите имя файла для открытия"
		globalscript.logging_print("info", "Attempt to open an unnamed file")
		return
	path_image = lineedit_openfile.text
	if not FileAccess.file_exists("Image_folder/" + path_image):
		lineedit_openfile.text = ""
		lineedit_openfile.placeholder_text = "Файла не существует"
		globalscript.logging_print("info", "Attempt to open a non-existent file{0}".format(["Image_folder/" + path_image]))
		return
	
	load_image()
	lineedit_openfile.text = ""
	lineedit_openfile.placeholder_text = "Файл загружен"
	
	
