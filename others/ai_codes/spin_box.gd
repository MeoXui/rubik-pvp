##Toàn bộ file code này dược viết bởi AI Gemini
extends SpinBox


func _ready() -> void:
	var line_edit := get_line_edit()
	
	# 1. Xóa độ rộng tối thiểu mặc định (thường là 4-5 ký tự) của LineEdit
	line_edit.add_theme_constant_override("minimum_character_width", 0)
	
	# 2. Lắng nghe cả khi giá trị đổi (bấm nút/code) và khi đang gõ phím
	value_changed.connect(func(_val): _update_width())
	line_edit.text_changed.connect(func(_txt): _update_width())
	
	# Cập nhật kích thước ngay khi khởi tạo
	_update_width()


func _update_width() -> void:
	var line_edit := get_line_edit()
	var current_text := line_edit.text
	if current_text.is_empty():
		current_text = "0"
		
	# Tính chiều rộng thực tế của chuỗi số hiện tại theo font và cỡ chữ đang dùng
	var font := line_edit.get_theme_font("font")
	var font_size := line_edit.get_theme_font_size("font_size")
	var text_width := font.get_string_size(current_text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
	
	# Cộng thêm khoảng đệm (padding) trái/phải của StyleBox và một chút khoảng trống cho con trỏ nhập liệu
	var style := line_edit.get_theme_stylebox("normal")
	var padding := style.content_margin_left + style.content_margin_right + 8.0
	
	# Ép chiều rộng SpinBox ôm sát nội dung
	custom_minimum_size.x = text_width + padding
	size.x = custom_minimum_size.x
