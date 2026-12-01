# Базовый интерфейс для полей в игре
# Поле 
#	должно иметь метки для расстановки сущностей игры (игроков, мяча)
#	должно регистрировать попадание мяча в зону гола
class_name BaseField
extends Node3D

signal ball_touched_floor(side: Global.Side)

#TODO: можно пойти дальше, и не выставлять маркеры наружу, а просто иметь функцию вида reset_round, 
# и переопределять её внутри полей - мб для какого-то поля не нужны будут такие маркеры
@export_category("Required Nodes")
@export var left_ball_spawn: Marker3D
@export var right_ball_spawn: Marker3D
@export var left_player_spawn: Marker3D
@export var right_player_spawn: Marker3D

@export var left_floor_zone: Area3D
@export var right_floor_zone: Area3D

func _ready() -> void:
	if not left_ball_spawn or not right_ball_spawn or not left_floor_zone or not right_floor_zone:
		push_error("Ошибка: В сцене поля не настроены обязательные узлы интерфейса BaseField!")
		return
		
	left_floor_zone.body_entered.connect(_on_left_floor_entered)
	right_floor_zone.body_entered.connect(_on_right_floor_entered)
	
func place_ball(ball: Ball, serving_side: Global.Side) -> void:
	if serving_side == Global.Side.LEFT:
		ball.setup_ball(left_ball_spawn.global_position)
	else:
		ball.setup_ball(right_ball_spawn.global_position)

func place_players(left_player: Player, right_player: Player) -> void:
	left_player.setup_player(left_player_spawn.global_position)
	right_player.setup_player(right_player_spawn.global_position)

func _on_left_floor_entered(_body: Node) -> void:
	ball_touched_floor.emit(Global.Side.LEFT)

func _on_right_floor_entered(_body: Node) -> void:
	ball_touched_floor.emit(Global.Side.RIGHT)
