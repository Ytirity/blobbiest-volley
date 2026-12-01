extends Node

const P1_CONTROLS = preload("res://entities/player/p1_controls.tres")
const P2_CONTROLS = preload("res://entities/player/p2_controls.tres")

const PLAYER_SCENE = preload("res://entities/player/player.tscn")
const BALL_SCENE = preload("res://entities/ball/ball.tscn")

var current_field: BaseField = null
var player1: Player = null
var player2: Player = null
var ball: Ball = null

@onready var gameplay_manager: GameplayManager = $GameplayManager
@onready var hud: HUD = $HUD

func _ready() -> void:
	setup_field()
	setup_entities()
	
	hide_game_objects()
	
	gameplay_manager.game_over.connect(_on_game_end)
	gameplay_manager.player_scored.connect(_on_player_scored)
	
	hud.field_changed.connect(_on_field_changed)
	hud.play_button_pressed.connect(_on_game_start)
	hud.show_menu()
	
func setup_field() -> void:
	if current_field != null:
		current_field.queue_free()
	
	current_field = load(Global.selected_field_path).instantiate() as BaseField
	add_child(current_field)
	
func setup_entities() -> void:
	player1 = PLAYER_SCENE.instantiate() as Player
	add_child(player1)
	player1.initialize(P1_CONTROLS, Global.p1_color)
	
	player2 = PLAYER_SCENE.instantiate() as Player
	add_child(player2)
	player2.initialize(P2_CONTROLS, Global.p2_color)
	
	ball = BALL_SCENE.instantiate() as Ball
	add_child(ball)
	
func reset_colors() -> void:
	player1.initialize(P1_CONTROLS, Global.p1_color)
	player2.initialize(P2_CONTROLS, Global.p2_color)
	
func hide_game_objects() -> void:
	# Скрываем визуально
	player1.hide()
	player2.hide()
	ball.hide()
	
	# Ставим на паузу их физические тики, чтобы они не падали и не реагировали на кнопки в меню
	player1.process_mode = PROCESS_MODE_DISABLED
	player2.process_mode = PROCESS_MODE_DISABLED
	ball.process_mode = PROCESS_MODE_DISABLED
	
func show_game_objects() -> void:
	# Возвращаем видимость
	player1.show()
	player2.show()
	ball.show()
	
	# Включаем физику обратно (режим наследования от Main)
	player1.process_mode = PROCESS_MODE_INHERIT
	player2.process_mode = PROCESS_MODE_INHERIT
	ball.process_mode = PROCESS_MODE_INHERIT
	
func _on_field_changed(_new_field: String) -> void:
	setup_field()
	
func _on_game_start() -> void:
	reset_colors()
	show_game_objects() 
	gameplay_manager.setup_match(ball, player1, player2, current_field)
	
func _on_player_scored(p1_score: int, p2_score: int) -> void:
	hud.update_score(p1_score, p2_score)
	
func _on_game_end(_winner_side: Global.Side) -> void:
	hide_game_objects()
	hud.show_menu()
