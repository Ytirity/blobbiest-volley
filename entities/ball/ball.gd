class_name Ball
extends RigidBody3D

signal ball_served

@onready var activation_area: Area3D = $ActivationArea

func _ready() -> void:
	activation_area.body_entered.connect(_on_activation_area_entered)

func setup_ball(new_position) -> void:
	freeze = true
	linear_velocity = Vector3.ZERO
	angular_velocity = Vector3.ZERO
	global_position = new_position

func _on_activation_area_entered(_body: Node) -> void:
	if freeze:
		freeze = false
		ball_served.emit()
