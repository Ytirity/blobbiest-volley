class_name GameplayManager
extends Node

signal player_scored(p1_score: int, p2_score: int)
signal game_over(winner_sode: Global.Side)

var ball: Ball
var player1: Player
var player2: Player
var field: BaseField

var score_p1: int = 0
var score_p2: int = 0

func setup_match(in_ball: Ball, p1: Player, p2: Player, in_field: BaseField) -> void:
	ball = in_ball
	player1 = p1
	player2 = p2
	field = in_field
	
	if not field.ball_touched_floor.is_connected(_on_ball_touched_floor):
		field.ball_touched_floor.connect(_on_ball_touched_floor)
	start_new_round(Global.Side.LEFT)
	
	score_p1 = 0
	score_p2 = 0
	
func start_new_round(serving_side: Global.Side) -> void:
	field.place_ball(ball, serving_side)
	field.place_players(player1, player2)

func _on_ball_touched_floor(side: Global.Side) -> void:
	match side:
		Global.Side.LEFT:
			score_p1 += 1
			start_new_round(Global.Side.LEFT)
		Global.Side.RIGHT:
			score_p2 += 1
			start_new_round(Global.Side.RIGHT)
			
	if (score_p1 == 5):
		game_over.emit(Global.Side.LEFT)
	if (score_p2 == 5):
		game_over.emit(Global.Side.RIGHT)
	if (score_p1 < 5 && score_p2 < 5):
		player_scored.emit(score_p1, score_p2)
	
