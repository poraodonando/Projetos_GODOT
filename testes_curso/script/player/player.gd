extends CharacterBody2D
class_name Player
@onready var texture: Sprite2D = $texture as Sprite2D
@onready var player: CharacterBody2D = $"."

var vel: Vector2

@export var speed: int 



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
#vel = move_and_slide(vel)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	input_mov_horizontal()
	
	

func input_mov_horizontal() -> void:
	var input_direction: float = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	vel.x = input_direction * speed 
	print(vel.x)
	
	
	
	pass
