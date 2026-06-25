class_name Buttonmanager
extends Control

@onready var moneyText: RichTextLabel = get_node("MarginContainer4/RichTextLabel")
@onready var textParent: VBoxContainer = get_node("HBoxContainer2/MarginContainer2/ScrollContainer/VBoxContainer")
@onready var scrollBar: ScrollContainer = get_node("HBoxContainer2/MarginContainer2/ScrollContainer")
@onready var upgradeParent: VBoxContainer = get_node("HBoxContainer2/MarginContainer/VBoxContainer")
var textElement = preload("res://text_log.tscn")
var upgradeButton = preload("res://upgrade_button.tscn")
@export var camera: CameraManager
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scrollBar.set_deferred("scroll_vertical", scrollBar.get_v_scroll_bar().max_value)
	moneyText.add_theme_font_override("normal_font", GameManage.get_font())
	for b: Buff in GameManage.getRegistry().buffs:
		var upgrade_button = UpgradeButton.new(b)
		upgradeParent.add_child(upgrade_button)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	moneyText.text = str(GameManage.cash)
	
func _on_button_pressed() -> void:
	if(GameManage.determineFlip()):
		makeText("heads")
		camera._flip(self)
		if(GameManage.multiplier == 10):
			makeText("you won", Color.GREEN)
	else:
		makeText("tails")

func makeText(text: String, color: Color = Color.WHITE) -> void:
	var log :RichTextLabel = textElement.instantiate()
	textParent.add_child(log)
	log.text = text
	log.add_theme_font_override("normal_font", GameManage.get_font())
	log.add_theme_font_size_override("normal_font_size", 32)
	var style := StyleBoxFlat.new()
	style.bg_color = Color.from_rgba8(0, 0, 0, 84)
	style.set_corner_radius_all(10)
	log.add_theme_stylebox_override("normal", style)
	log.add_theme_color_override("default_color", color)
	log.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	log.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	log.custom_minimum_size = Vector2(500, 50)
	scroll_to_bottom.call_deferred()

func scroll_to_bottom() -> void:
	var stb := func():
		scrollBar.scroll_vertical = scrollBar.get_v_scroll_bar().max_value
	stb.call_deferred()
