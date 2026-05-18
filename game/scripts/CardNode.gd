extends Panel
class_name CardNode

signal card_dropped(card_node, drop_position)

var data: CardData

var dragging := false
var drag_offset := Vector2.ZERO
var original_position := Vector2.ZERO


@onready var art: TextureRect = $Art
@onready var name_label: Label = $NameLabel
@onready var cost_label: Label = $CostLabel
@onready var power_label: Label = $PowerLabel
@onready var text_label: Label = $TextLabel


func setup(card_data: CardData) -> void:
	data = card_data

	name_label.text = data.card_name
	cost_label.text = "Cost: %d" % data.cost
	power_label.text = "Power: %d" % data.power
	text_label.text = data.effect_text

	if data.art:
		art.texture = data.art


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			dragging = true
			original_position = position
			drag_offset = get_global_mouse_position() - global_position
			move_to_front()
		else:
			if dragging:
				dragging = false
				card_dropped.emit(self, global_position)

	elif event is InputEventMouseMotion and dragging:
		global_position = get_global_mouse_position() - drag_offset
