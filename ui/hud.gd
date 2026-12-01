class_name HUD
extends Control

signal play_button_pressed
signal field_changed(new_path: String)

@onready var menu_background: ColorRect = $MenuBackground
@onready var main_menu: CenterContainer = $MainMenu
@onready var in_game_ui: Control = $InGameUI
@onready var score_label: Label = $InGameUI/ScoreLabel

@onready var p1_color_picker: ColorPickerButton = $MainMenu/MainLayout/SettingsGrid/P1ColorPicker
@onready var p2_color_picker: ColorPickerButton = $MainMenu/MainLayout/SettingsGrid/P2ColorPicker
@onready var field_option_button: OptionButton = $MainMenu/MainLayout/SettingsGrid/FieldOptionButton

@onready var play_button: Button = $MainMenu/MainLayout/PlayButton

var field_paths: Dictionary = {
	0: &"res://fields/beach/beach.tscn",
	1: &"res://fields/basketball/basketball.tscn"
}

func _ready() -> void:
	
	field_option_button.clear()
	field_option_button.add_item("Пляж", 0)
	field_option_button.add_item("Баскетбол", 1)
	
	p1_color_picker.color = Global.p1_color
	p2_color_picker.color = Global.p2_color
	
	for id in field_paths:
		if field_paths[id] == Global.selected_field_path:
			field_option_button.select(id)
			break
	
	p1_color_picker.color_changed.connect(_on_p1_color_changed)
	p2_color_picker.color_changed.connect(_on_p2_color_changed)
	
	field_option_button.item_selected.connect(_on_field_selected)
	play_button.pressed.connect(_on_play_pressed)
	
	show_menu()
	
func show_menu() -> void:
	menu_background.show()
	main_menu.show()
	in_game_ui.hide()
	
func show_game_ui() -> void:
	menu_background.hide()
	main_menu.hide()
	in_game_ui.show()

func _on_p1_color_changed(color: Color) -> void:
	Global.p1_color = color
	Global.save_settings()

func _on_p2_color_changed(color: Color) -> void:
	Global.p2_color = color
	Global.save_settings()

func _on_field_selected(id: int) -> void:
	var path = field_paths[id]
	Global.selected_field_path = path
	Global.save_settings()
	field_changed.emit(path)

func _on_play_pressed() -> void:
	update_score(0, 0)
	show_game_ui()
	play_button_pressed.emit()

func update_score(p1_score: int, p2_score: int) -> void:
	score_label.text = str(p1_score) + "  :  " + str(p2_score)
