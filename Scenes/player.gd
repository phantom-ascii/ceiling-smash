extends CharacterBody2D

@export var speed = 300.0
@export var jump_vel = -400.0
@export var dash_speed_multip = 2

@onready var dash_cooldown = %DashCoolDown
@onready var dash_duration = %DashDuration

var direction = Vector2(0, 0)
var is_dashing = false
var can_dash = true
var is_double_jump = 2

func _physics_process(delta: float) -> void:
	
	direction = Input.get_axis("left", "right")
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		jump()
	elif Input.is_action_just_pressed("jump") and is_double_jump == 2: # handle double jump
		jump()
		is_double_jump -= 1
	elif Input.is_action_just_pressed("jump") and is_double_jump == 1: # handle double jump
		jump()
		is_double_jump -= 1
	
	if is_on_floor() or is_on_ceiling():
		is_double_jump = 2
	
	# left and right movement + dash
	if is_dashing == false:
		if direction:
			velocity.x = direction * speed
		else:
			velocity.x = move_toward(velocity.x, 0, speed)
	else :
		if direction:
			can_dash = false
			
			dash_duration.start()
			dash_cooldown.start()
			
			velocity.x = direction * speed * dash_speed_multip
			
			print("dashing")
		else:
			velocity.x = move_toward(velocity.x, 0, speed)
	
	if (Input.is_action_just_pressed("dash") and can_dash):
		is_dashing = true

	
	move_and_slide()

func _on_dash_duration_time_out():
	is_dashing = false
	print("dahs finished")

func _on_dash_cooldown_time_out():
	can_dash = true

func jump():
	velocity.y = jump_vel


func _on_dash_cool_down_timeout() -> void:
	pass # Replace with function body.


func _on_dash_duration_timeout() -> void:
	pass # Replace with function body.
