extends ParallaxBackground

#class_name background

@export var can_process: bool
@export var layer_speed: Array




func _ready() -> void:
	if !can_process:
		set_physics_process(false)




func _process(delta: float) -> void:
	
	for index in get_child_count():
		if get_child(index) is ParallaxLayer:
			get_child(index).motion_offset.x -= delta * layer_speed[index]
		
		
