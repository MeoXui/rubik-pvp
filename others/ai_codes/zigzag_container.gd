@tool ##Toàn bộ file code này dược viết bởi AI Claude
class_name ZigzagContainer
extends Container
## Xếp các Control con theo đường zigzag, theo trục X hoặc trục Y.

enum Direction {
	HORIZONTAL, ## Đi theo X, zigzag theo Y.
	VERTICAL,   ## Đi theo Y, zigzag theo X.
}

@export var direction: Direction = Direction.VERTICAL:
	set(value):
		direction = value
		_refresh()

## Số làn. 2 = so le trên/dưới; 3 trở lên = 0,1,2,1,0...
@export_range(1, 16) var lanes: int = 2:
	set(value):
		lanes = maxi(value, 1)
		_refresh()

## Khoảng cách giữa hai phần tử liên tiếp trên trục chính (âm = lồng vào nhau).
@export var main_separation: int = 4:
	set(value):
		main_separation = value
		_refresh()

## Khoảng cách giữa các làn (âm = chồng lên nhau).
@export var cross_separation: int = 4:
	set(value):
		cross_separation = value
		_refresh()

## Bắt đầu từ làn cuối thay vì làn đầu.
@export var start_reversed: bool = false:
	set(value):
		start_reversed = value
		_refresh()


func _notification(what: int) -> void:
	if what == NOTIFICATION_SORT_CHILDREN:
		_sort_zigzag()


func _get_minimum_size() -> Vector2:
	var children := _get_layout_children()
	if children.is_empty():
		return Vector2.ZERO

	var main := int(direction) # 0 = x, 1 = y
	var cross := 1 - main

	var cursor := 0.0
	var length := 0.0
	for child in children:
		var child_min := child.get_combined_minimum_size()
		length = maxf(length, cursor + child_min[main])
		cursor += child_min[main] + main_separation

	var lane_size := _get_lane_size(children, cross)
	var lane_step := maxf(lane_size + cross_separation, 0.0)

	var result := Vector2.ZERO
	result[main] = length
	result[cross] = lane_size + lane_step * (lanes - 1)
	return result


func _sort_zigzag() -> void:
	var children := _get_layout_children()
	if children.is_empty():
		return

	var main := int(direction)
	var cross := 1 - main

	# Chia phần trống trên trục chính cho các con có cờ Expand.
	var total_ratio := 0.0
	for child in children:
		if _get_main_flags(child) & SIZE_EXPAND:
			total_ratio += child.size_flags_stretch_ratio
	var extra := maxf(size[main] - _get_minimum_size()[main], 0.0)

	# Các làn chia đều phần không gian trên trục vuông góc,
	# nhưng không nhỏ hơn kích thước tối thiểu của node con lớn nhất.
	var shared_size := (size[cross] - cross_separation * (lanes - 1)) / lanes
	var lane_size := maxf(_get_lane_size(children, cross), shared_size)
	var lane_step := maxf(lane_size + cross_separation, 0.0)

	var cursor := 0.0
	for i in children.size():
		var child := children[i]
		var item_size := child.get_combined_minimum_size()[main]
		if total_ratio > 0.0 and _get_main_flags(child) & SIZE_EXPAND:
			item_size += extra * child.size_flags_stretch_ratio / total_ratio

		var pos := Vector2.ZERO
		pos[main] = cursor
		pos[cross] = _get_lane(i) * lane_step

		var cell := Vector2.ZERO
		cell[main] = item_size
		cell[cross] = lane_size

		# Tự áp dụng Fill / Shrink Begin / Center / End trong ô.
		fit_child_in_rect(child, Rect2(pos, cell))
		cursor += item_size + main_separation


func _get_lane(index: int) -> int:
	if lanes == 1:
		return 0
	var period := 2 * (lanes - 1)
	var step := index % period
	var lane := step if step < lanes else period - step
	return lanes - 1 - lane if start_reversed else lane


func _get_layout_children() -> Array[Control]:
	var result: Array[Control] = []
	for node in get_children():
		var control := node as Control
		if control and control.visible and not control.top_level:
			result.append(control)
	return result


func _get_lane_size(children: Array[Control], cross: int) -> float:
	var lane_size := 0.0
	for child in children:
		lane_size = maxf(lane_size, child.get_combined_minimum_size()[cross])
	return lane_size


func _get_main_flags(child: Control) -> int:
	if direction == Direction.HORIZONTAL:
		return child.size_flags_horizontal
	return child.size_flags_vertical


func _refresh() -> void:
	update_minimum_size()
	queue_sort()
