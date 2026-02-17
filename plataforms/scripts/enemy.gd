extends CharacterBody2D
class_name EnemyBase


const SPEED = 700.0
var direction := -1;

var wall_detector 
var texture

@export var enemy_score := 200;


@onready var anim: AnimatedSprite2D = $anim as AnimatedSprite2D

var can_spanw = false
var spanw_instance : PackedScene = null
var spanw_instance_position





########## Função da gravidade
func _apply_gravity(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
	
############ função de movimento
func movement(delta):
	velocity.x = direction * SPEED * delta
	move_and_slide()
	
########### função de mudar direção
func flip_direction():
	if wall_detector.is_colliding():
		direction *= -1
		wall_detector.scale.x *= -1
		

##########     MATANDO O INIMIGO DO CHÃO    ############

func kill_ground_enemy(anim_name: StringName) -> void:
	
	kill_and_score()


##########     MATANDO O INIMIGO DO AR    ############
func kill_air_enemy() -> void:
	
	kill_and_score()
		
		
	
	pass
	
############## FUNÇÃO PARA MATAR E AUMENTAR O SCORE

func kill_and_score():
	#Globals.score += enemy_score
	queue_free()
	if can_spanw:
		spanw_new_enemy()

		################ O FLIP NAO ESTÁ FUNCIONANDO!!!!
#	if direction == 1:
#		texture.flip_h = true
#	else:
#		texture.flip_h = false
	
	
func spanw_new_enemy():
	var instance_scene = spanw_instance.instantiate()
	get_tree().root.add_child(instance_scene)
	instance_scene.global_position = spanw_instance_position.global_position
	pass
		

func _on_anim_animation_finished(anin_name: StringName) -> void:
	
	
	pass
	
	
