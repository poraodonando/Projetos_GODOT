extends CharacterBody2D


const SPEED = 150.0
const JUMP_VELOCITY = -300.0

var is_jump := false
@onready var animate := $anima as AnimatedSprite2D


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	
		

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		
		velocity.y = JUMP_VELOCITY
		is_jump = true
		
	elif  is_on_floor():
		is_jump = false
		

		
	

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		animate.scale.x = direction;
		if !is_jump:
			animate.play("run");
	
	elif is_jump:
		animate.play("jump")
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		animate.play("idle");

	move_and_slide()
