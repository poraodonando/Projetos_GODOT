extends Node2D

const WAIT_DURATION := 1.0;

@onready var plattaform:= $plattaform as AnimatableBody2D;

@export var move_speed := 3.0;
@export var distance := 192;
@export var move_horizontal := true;

var follow := Vector2.ZERO;
var center := 16;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_move_plattaform();


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	plattaform.position = plattaform.position.lerp(follow,0.5);

func _move_plattaform():
	var move_direction = Vector2.RIGHT * distance if move_horizontal else Vector2.UP * distance
	var duration = move_direction.length()/ float(move_speed * center);
	
	var plattaform_tween = create_tween().set_loops().set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT);
	
	#Metodos opcionais: .set_trans(), .set_ease, .set_delay()
	
	plattaform_tween.tween_property(self, "follow", move_direction, duration).set_delay(WAIT_DURATION)
	plattaform_tween.tween_property(self, "follow", Vector2.ZERO, duration).set_delay(duration + WAIT_DURATION * 0.5)
