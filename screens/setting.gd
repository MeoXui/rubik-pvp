extends Node


@onready var ctn_setting: MarginContainer = $ctn_setting/margin
const SAVE_PATH = "user://saved_settings.cfg"


#thiết lập chế độ chơi
var online = false
var mode = 1 #-1: Đấu tập ; 0: Đấu nhanh ; 1: Đấu thường ; 2: Đấu hạng
var turnbased := true


#thiết lập rubik
var rubiksize := 3
var get_rubik_sides: Array:
	get():
		return set_rubik_sides[rubiksize]
var set_rubik_sides = {
	2 : [null, 1, -1],
	3 : [0, 1, -1],
	4 : [null, 1, 2, -2, -1]
}


#thiết lập mặt rubik
@onready var grid_colors: GridContainer = %grid_colors
@onready var color_up: ColorPickerButton = grid_colors.get_node("color_up")
@onready var color_down: ColorPickerButton = grid_colors.get_node("color_down")
@onready var color_front: ColorPickerButton = grid_colors.get_node("color_front")
@onready var color_back: ColorPickerButton = grid_colors.get_node("color_back")
@onready var color_right: ColorPickerButton = grid_colors.get_node("color_right")
@onready var color_left: ColorPickerButton = grid_colors.get_node("color_left")
var default_colors = {
	Vector3i(0, 1, 0) : Color.WHITE,
	Vector3i(0, -1, 0) : Color.YELLOW,
	Vector3i(0, 0, 1) : Color.RED,
	Vector3i(0, 0, -1) : Color.ORANGE,
	Vector3i(1, 0, 0) : Color.BLUE,
	Vector3i(-1, 0, 0) : Color.GREEN
}
var get_set_colors = default_colors.duplicate()


#thiết lập phím tắt
var axis_rotate_names := PackedStringArray([
	"+X", "-X", "+Y", "-Y", "+Z", "-Z"
])
var r3_rotate_names := PackedStringArray([
	"+R", "-R", "+M", "-M", "+L", "-L",
	"+U", "-U", "+E", "-E", "+D", "-D",
	"+F", "-F", "+S", "-S", "+B", "-B"
])
var axis_rotate_values = {
	"±H" : Rotate.HOLD,
	"+X" : Rotate.new( 0, null, 1), "-X" : Rotate.new( 0, null, -1),
	"+Y" : Rotate.new( 1, null, 1), "-Y" : Rotate.new( 1, null, -1),
	"+Z" : Rotate.new(-1, null, 1), "-Z" : Rotate.new(-1, null, -1),
}
var r3_rotate_values = {
	"+R" : Rotate.new( 0,  1,  1), "-R" : Rotate.new( 0,  1, -1),
	"+M" : Rotate.new( 0,  0, -1), "-M" : Rotate.new( 0,  0,  1),
	"+L" : Rotate.new( 0, -1, -1), "-L" : Rotate.new( 0, -1,  1),
	
	"+U" : Rotate.new( 1,  1,  1), "-U" : Rotate.new( 1,  1, -1),
	"+E" : Rotate.new( 1,  0, -1), "-E" : Rotate.new( 1,  0,  1),
	"+D" : Rotate.new( 1, -1, -1), "-D" : Rotate.new( 1, -1,  1),
	
	"+F" : Rotate.new(-1,  1,  1), "-F" : Rotate.new(-1,  1, -1),
	"+S" : Rotate.new(-1,  0,  1), "-S" : Rotate.new(-1,  0, -1),
	"+B" : Rotate.new(-1, -1, -1), "-B" : Rotate.new(-1, -1,  1),
}
var shortcuts_axis = {
}
var shortcuts_rubik3 = {
}


#thiết lập vuốt
var display_swipe_instructions = true:
	set(v):
		display_swipe_instructions = v
		var config = ConfigFile.new()
		if config.load(SAVE_PATH) != OK:
			return
		config.set_value("Swipe", "display_instructions", v)
		config.save(SAVE_PATH)


func _ready() -> void:
	#save_settings()
	#display_swipe_instructions = true
	load_settings()


func remap_action(action_name: String, new_event: InputEvent) -> void:
	InputMap.action_erase_events(action_name)
	InputMap.action_add_event(action_name, new_event)
	save_settings()

#chỗ này chưa tối ưu, nhớ xửa
func save_settings():
	var config = ConfigFile.new()
	
	for action in axis_rotate_names:
		var events = InputMap.action_get_events(action)
		if events.size() > 0:
			config.set_value("Controls", action, events[0])
	
	for action in axis_rotate_names:
		var events = InputMap.action_get_events(action)
		if events.size() > 0:
			config.set_value("Controls", action, events[0])
	
	config.save(SAVE_PATH)

#chỗ này chưa tối ưu, nhớ xửa
func load_settings():
	var config = ConfigFile.new()
	if config.load(SAVE_PATH) != OK:
		return
	
	load_colors(config)
	display_swipe_instructions = config.get_value("Swipe", "display_instructions", false)
	
	for action in axis_rotate_names:
		#print_debug(axis_rotate_values[action])
		if config.has_section_key("Controls", action):
			var event = config.get_value("Controls", action)
			print_debug(event)
			InputMap.action_erase_events(action)
			InputMap.action_add_event(action, event)
	
	for action in r3_rotate_names:
		if config.has_section_key("Controls", action):
			var event = config.get_value("Controls", action)
			InputMap.action_erase_events(action)
			InputMap.action_add_event(action, event)


func save_colors(color: Color, key: Vector3i):
	get_set_colors[key] = color
	var config = ConfigFile.new()
	config.set_value("Colors", "seted_olors", get_set_colors)
	config.save(SAVE_PATH)


func load_colors(config: ConfigFile):
	get_set_colors = config.get_value("Colors", "seted_olors", default_colors.duplicate())
	color_up.color = get_set_colors[Vector3i(0, 1, 0)]
	color_down.color = get_set_colors[Vector3i(0, -1, 0)]
	color_front.color = get_set_colors[Vector3i(0, 0, 1)]
	color_back.color = get_set_colors[Vector3i(0, 0, -1)]
	color_right.color = get_set_colors[Vector3i(1, 0, 0)]
	color_left.color = get_set_colors[Vector3i(-1, 0, 0)]

func reset_to_default() -> void:
	get_set_colors = default_colors.duplicate()
	display_swipe_instructions = false
	InputMap.load_from_project_settings()
	save_settings()


func _on_btn_toggled(toggled_on: bool) -> void:
	ctn_setting.visible = toggled_on
