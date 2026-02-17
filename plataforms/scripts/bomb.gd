extends RigidBody2D
@onready var collision: CollisionShape2D = $collision


const EXPLOSION = preload("res://prefabs/explosion.tscn")


func _on_body_entered(body):
	if body.name == "player":
		body._take_damage()
	visible = false
	var explosion_instance = EXPLOSION.instantiate()
	get_parent().add_child(explosion_instance)
	explosion_instance.global_position = global_position
	collision.set_deferred("disabled",true)
	await explosion_instance.animation_finished
	queue_free()
	
