extends CharacterBody2D
class_name EnemyBase


const SPEED = 700.0
var direction := -1;

var wall_detector 
var texture


@onready var anim: AnimatedSprite2D = $anim as AnimatedSprite2D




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
		
		################ O FLIP NAO ESTÁ FUNCIONANDO!!!!
#	if direction == 1:
#		texture.flip_h = true
#	else:
#		texture.flip_h = false
	
	
	
	
func _on_anim_animation_finished(anin_name: StringName) -> void:
	
	
	pass
	
	
