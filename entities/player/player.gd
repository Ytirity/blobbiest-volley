class_name Player
extends CharacterBody3D

@export var controls: PlayerControls

@export var speed: float = 20.0
@export var jump_velocity: float = 25.0
@export var min_jump_velocity: float = 10.0

@onready var player_mesh: Node3D = $Model
@onready var anim_player: AnimationPlayer = $AnimationPlayer

var gravity: float = 20.0

var was_in_air: bool = false
var jump_anim: bool = true


func _physics_process(delta: float) -> void:
	if not controls: return
	
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	if Input.is_action_just_pressed(controls.jump) and is_on_floor():
		velocity.y = jump_velocity
		
	if Input.is_action_just_released(controls.jump) and velocity.y > min_jump_velocity:
		velocity.y = min_jump_velocity
		
	var direction := Input.get_axis(controls.move_left, controls.move_right)
	if direction:
		velocity.z = direction * speed
	else: 
		velocity.z = move_toward(velocity.z, 0, speed)
		
	var just_landed = is_on_floor() and was_in_air
	was_in_air = not is_on_floor()
	
	move_and_slide()
	
	if just_landed:
		anim_player.play("land")
	else:
		if not anim_player.is_playing() or anim_player.current_animation == "idle":
			if is_on_floor():
				anim_player.play("idle")
			else:
				if velocity.y > 0:
					if jump_anim:
						anim_player.play("jump")
						jump_anim = false
				else:
					jump_anim = true
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		
		if collider is Ball:
			var kick_direction = -collision.get_normal()
			
			var raw_force = velocity.length() * 0.5 + 3.0
			var kick_force = clampf(raw_force, 0.0, 10.0)
			collider.apply_central_impulse(kick_direction * kick_force)

func initialize(player_controls: PlayerControls, player_color: Color) -> void:
	self.controls = player_controls
	
	if is_node_ready():
		set_color(player_color)
	else:
		ready.connect(func(): set_color(player_color), CONNECT_ONE_SHOT)
		
func setup_player(new_position) -> void:
	velocity = Vector3.ZERO
	global_position = new_position
	
func set_color(new_color: Color) -> void:
	var material = StandardMaterial3D.new()
	material.albedo_color = new_color
	
	player_mesh.material_override = material
