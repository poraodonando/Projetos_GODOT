extends EnemyBase


@export var enemy_score := 200;


func _on_hitbox_body_entered(body: Node2D) -> void:
	anim.play("hurt");
	



		
