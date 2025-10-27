extends EnemyBase


func _ready():
	wall_detector = $wall_detector
	texture = $texture

func _physics_process(delta: float) -> void:
	_apply_gravity(delta)
	movement(delta)
	flip_direction()
