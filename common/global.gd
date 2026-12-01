extends Node

#TODO: мб в отдельный файл
enum Side {LEFT, RIGHT}

const SETTINGS_PATH = "user://settings.cfg"

const SETTINGS_COLORS_SECTION = "PlayerColors"
const SETTINGS_COLORS_P1 = "p1_color"
const SETTINGS_COLORS_P2 = "p2_color"

const SETTINGS_GAMEPLAY_SECTION = "Gameplay"
const SETTINGS_SELECTED_FIELD = "selected_field"

var p1_color: Color = Color.RED
var p2_color: Color = Color.BLUE
var selected_field_path: String = "res://fields/beach/beach.tscn"

func _ready() -> void:
	load_settings()
	
func save_settings() -> void:
	var config = ConfigFile.new()
	
	config.set_value(SETTINGS_COLORS_SECTION, SETTINGS_COLORS_P1, p1_color)
	config.set_value(SETTINGS_COLORS_SECTION, SETTINGS_COLORS_P2, p2_color)
	config.set_value(SETTINGS_GAMEPLAY_SECTION, SETTINGS_SELECTED_FIELD, selected_field_path)
	
	var error = config.save(SETTINGS_PATH)
	if error != OK:
		print("Не удалось сохранить настройки на диск. Код ошибки: ", error)

func load_settings() -> void:
	var config = ConfigFile.new()
	
	var error = config.load(SETTINGS_PATH)
	
	if error != OK:
		print("Файл сохранений не найден (первый запуск). Используются настройки по умолчанию.")
		return
		
	p1_color = config.get_value(SETTINGS_COLORS_SECTION, SETTINGS_COLORS_P1, Color.RED)
	p2_color = config.get_value(SETTINGS_COLORS_SECTION, SETTINGS_COLORS_P2, Color.BLUE)
	selected_field_path = config.get_value(SETTINGS_GAMEPLAY_SECTION, SETTINGS_SELECTED_FIELD, "res://fields/beach_field/beach_field.tscn")
	print("Настройки успешно загружены с диска!")
