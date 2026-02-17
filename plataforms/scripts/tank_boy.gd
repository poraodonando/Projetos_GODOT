extends CharacterBody2D

const SPEED = 5000
const BOMB = preload("res://prefabs/bomb.tscn")
const MISSIL = preload("res://prefabs/misil.tscn")
const LOSE_BOSS = preload("res://prefabs/lose_boss.tscn")

var direction = -1

@onready var wall_detector: RayCast2D = $wall_detector
@onready var sprite: Sprite2D = $sprite
@onready var missil_point: Marker2D = %missil_point
@onready var bomb_point: Marker2D = %bomb_point

@onready var anin_tree: AnimationTree = $anin_tree
@onready var state_machine = anin_tree["parameters/playback"]

#@export var boss_instance = PackedScene

#############FLAGS PARA O ESTADO DO BOSS
var turn_count := 0 
var missil_count := 0
var bomb_count := 0
var boss_life := 1
var can_launch_missil := true
var can_launch_bomb := true
var player_hit := false





func  _ready() -> void:
	set_physics_process(false)



func _physics_process(delta: float) -> void:
	
	if wall_detector.is_colliding():
		direction *= -1
		wall_detector.scale.x *= -1
		turn_count += 1
	
	
	match state_machine.get_current_node():
		"moving":
			$hurt_box/collision.set_deferred("disabled",true)
			set_collision_layer_value(8,true)
			set_collision_layer_value(3,false)
			if direction == 1:
				velocity.x = SPEED * delta
				sprite.flip_h = true
			else:
				velocity.x = -SPEED * delta
				sprite.flip_h = false
		#velocity.x = move_toward(velocity.x,0,SPEED) 
			
		"missil_atack": #
			velocity.x = 0
			await  get_tree().create_timer(2.0).timeout
			
			if can_launch_missil:
				launch_missil()
				can_launch_missil = false
			
		"hide_bomb": #hide_bomb
			velocity.x = 0
			await  get_tree().create_timer(2.0).timeout
			
			if can_launch_bomb:
				trow_bomb()
				can_launch_bomb = false
				
				
		"vulnerable":
			can_launch_missil = false
			can_launch_bomb = false
			await  get_tree().create_timer(2.0).timeout
			set_collision_layer_value(8,false)
			set_collision_layer_value(3,true)
			player_hit = false
			$hurt_box/collision.set_deferred("disabled",false)
			
	if turn_count <= 2:
		anin_tree.set("parameters/conditions/can_move",true)
		anin_tree.set("parameters/conditions/time_missil",false)
	elif missil_count >= 4:
		anin_tree.set("parameters/conditions/time_bomb",true)
		missil_count = 0
	elif  bomb_count >= 3:
		anin_tree.set("parameters/conditions/is_vulnerable",true)
		bomb_count = 0
	else :
		anin_tree.set("parameters/conditions/can_move", false)
		anin_tree.set("parameters/conditions/is_vulnerable", false)
		anin_tree.set("parameters/conditions/time_bomb", false)
		anin_tree.set("parameters/conditions/time_missil", true)
		pass
	
	if boss_life <= 0 :
		state_machine.travel("death")
		pass
	
	move_and_slide()
	
	
	
	
func trow_bomb():
	
	if bomb_count <= 3:
		var bomb_instance = BOMB.instantiate()
		add_sibling(bomb_instance)
		bomb_instance.global_position = bomb_point.global_position
		bomb_instance.apply_impulse(Vector2(randi_range(direction *30,direction * 200),randi_range(-200,-400)))
		$bomb_cooldown.start()
		bomb_count += 1

func  launch_missil():
	
	if missil_count <= 4:
		var missil_instance = MISSIL.instantiate()
		add_sibling(missil_instance)
		missil_instance.global_position = bomb_point.global_position
		missil_instance.set_direction(direction)
		$missil_cooldown.start()
		missil_count += 1

func _on_bomb_cooldown_timeout() -> void:
	can_launch_bomb = true
	#trow_bomb()


func _on_missil_cooldown_timeout() -> void:
	can_launch_missil = true
	#launch_missil()


func _on_player_detector_body_entered(body) :
	set_physics_process(true)
	pass # Replace with function body.


func _on_hurt_box_body_entered(body: Node2D) -> void:
	body.velocity = Vector2(50,-300)
	player_hit = true
	turn_count = 0
	boss_life -= 1
	print("O jogador me acertou")
	pass # Replace with function body.

func  create_lose_boss():
	var boss_scene = LOSE_BOSS.instantiate()
	add_child(boss_scene)
	boss_scene.global_position = position
	
