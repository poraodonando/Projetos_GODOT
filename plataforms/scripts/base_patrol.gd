extends EnemyBase




@onready var spanw_enemy: Marker2D = $"../spanw_enemy"

func _ready() -> void:
	spanw_instance = preload("res://actors/cherry.tscn")
	spanw_instance_position = spanw_enemy
	can_spanw = true
	anim.animation_finished.connect(kill_air_enemy)
	

	



		
