extends CharacterBody2D

# export vars
@export var speed = 300.0
@export var jump_vel = -400.0
@export var dash_speed_multip = 2
@export var grav_multip: float = 0.7

# coded vars cuz who actually hardcodes in this era
var direction = Vector2(0, 0)
var is_double_jump = 2

func _physics_process(delta: float) -> void:
	
	direction = Input.get_axis("left", "right") # input output thing mabob
	
	# alot of double jump mechanics lol
	if not is_on_floor():
		velocity += get_gravity() * delta * grav_multip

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
		is_double_jump = 2 #wait is this hard coding~
	# there was probably a better way to code that tbf but its alright
	
	# right and left
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	
	# png flippping
	if direction == 1:
		%Player_Sprite2D.flip_h = true
	if direction == -1:
		%Player_Sprite2D.flip_h = false
	
	move_and_slide()

func jump():
	velocity.y = jump_vel
