extends CharacterBody2D

const SPEED := 150.0
const JUMP_FORCE := -400.0
const AIR_FRICTION := 0.5
const COIN_SCENE := preload("res://prefabs/coin_rigid.tscn")

var gravity = 1000;
var is_jumping := false;
var direction 
var is_hurted := false; 
var knockback_vector := Vector2.ZERO;
var knockback_power := 20

@onready var jump_sfx: AudioStreamPlayer = $jump_sfx
@onready var anima := $anim as AnimatedSprite2D 
@onready var remote_transform := $remote as RemoteTransform2D;
@onready var destroy_sfx = preload("res://sounds/destroy_sfx.tscn")

signal player_has_died();

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		#velocity.x = 0

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_FORCE
		is_jumping = true;
		jump_sfx.play();
	elif is_on_floor():
		is_jumping = false;
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		#velocity.x =lerp(velocity.x, direction * SPEED,AIR_FRICTION)
		velocity.x = direction * SPEED
		anima.scale.x = direction;
		
		#if !is_jumping:
			#anima.play("run");
		#elif is_jumping:
		##anima.play("jump")
			
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		#anima.play("idle");
	
	if knockback_vector != Vector2.ZERO:
		velocity = knockback_vector
	
	_set_state();
	move_and_slide()

	for platforms in get_slide_collision_count():
		
		var collision = get_slide_collision(platforms)
		
		if collision.get_collider().has_method("as_collided_with"):
			collision.get_collider().as_collided_with(collision,self)


func _on_hurtbox_body_entered(body: Node2D) -> void:
	#if body.is_in_group("enemies"):
		#queue_free();
	
	var knockback = Vector2((global_position.x - body.global_position.x) * knockback_power,-200)
	_take_damage(knockback)

	
	if body.is_in_group("fireball"):
		body.queue_free()
		
	
	print("Vidas: " , Globals.player_life);
	
	
func  _follow_camera(camera):
	var camera_path = camera.get_path();
	remote_transform.remote_path = camera_path
	
	
func  _take_damage(knockback_force := Vector2.ZERO, duration := 0.25):
	
	if Globals.player_life > 0 :
		Globals.player_life -= 1;
	else:
		queue_free();
		emit_signal("player_has_died");
	
	if knockback_force != Vector2.ZERO:
		knockback_vector = knockback_force
		
		var knockback_tween := get_tree().create_tween();
		knockback_tween.parallel().tween_property(self, "knockback_vector", Vector2.ZERO,duration)
		
		anima.modulate = Color(1,0,0,1);
		knockback_tween.parallel().tween_property(anima, "modulate", Color(1, 1, 1, 1),duration)
	lose_coins()
	is_hurted = true;
	await get_tree().create_timer(.3).timeout
	is_hurted = false;

func _set_state():
	var state = "idle";
	
	if !is_on_floor():
		state = "jump";
	elif direction != 0:
		state = "run"
	
	if is_hurted:
		state = "hurt"
	
	if anima.name != state:
		anima.play(state)

func _on_head_collider_body_entered(body):
	if body.has_method("break_sprite"):
		body.hitpoints -= 1;
		if body.hitpoints < 0 :
			body.break_sprite();
			play_destroy_sfx()
		else :
			body.animation_player.play("hit")
			body.hit_block_sfx.play()
			body.create_coin()
		
func play_destroy_sfx():
	var sound_sfx = destroy_sfx.instantiate()
	get_parent().add_child(sound_sfx)
	sound_sfx.play()
	await sound_sfx.finished
	sound_sfx.queue_free()
	pass
		
func  lose_coins():
	var lost_coins : int =  min(Globals.coins,5)
	set_collision_layer_value(2,true)
	Globals.coins -= lost_coins
	
	for i in lost_coins:
		var  coin = COIN_SCENE.instantiate()
		#get_parent().add_child(coin)
		get_parent().call_deferred("add_child",coin)
		coin.global_position = global_position
		coin.apply_impulse(Vector2(randi_range(-100,100),-250))
	await get_tree().create_timer(0.1).timeout
	set_collision_layer_value(2,false)
	pass

func handle_death_zone():
	
	if Globals.player_life > 0:
		Globals.player_life -= 1
		visible = false
		set_physics_process(false)
		
		await get_tree().create_timer(1.0).timeout
		Globals.respawn_player()
		visible = true
		set_physics_process(true)
	else :
		visible = false
		await  get_tree().create_timer(0.5).timeout
		Globals.go_start();
		visible = true
		
		
		
		pass
