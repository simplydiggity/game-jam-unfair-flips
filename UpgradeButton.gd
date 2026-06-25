class_name UpgradeButton
extends Button

var buff: Buff


func _init(assigned_buff: Buff) -> void:
	self.buff = assigned_buff

func _ready() -> void:
	pressed.connect(click)
	text = "upgrade " + buff.buff_name
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	custom_minimum_size = Vector2(0, 100)
	add_theme_font_override("font", GameManage.get_font())

func click() -> void:
	buff.upgrade()
