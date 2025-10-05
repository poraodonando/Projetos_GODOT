extends AnimatableBody2D

@onready var anim := $anima as AnimationPlayer
@onready var respown_timer := $respawn_timer as Timer
@onready var respown_position := global_position

@export var reset_time := 3;

var velocity := Vector2.ZERO
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var is_triggered := false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_physics_process(false);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	velocity.y += gravity * delta
	position += velocity * delta

func as_collided_with(collision: KinematicCollision2D,collider: CharacterBody2D):
	if !is_triggered:
		is_triggered = true
		anim.play("shake") 
		velocity = Vector2.ZERO


func _on_anima_animation_finished(anim_name: StringName) -> void:
	set_physics_process(true)
	respown_timer.start(reset_time)


func _on_respawn_timer_timeout() -> void:
	set_physics_process(false)
	global_position = respown_position
	
	if is_triggered:
		var spanw_tween = create_tween().set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_IN_OUT)
		spanw_tween.tween_property($texture, "scale", Vector2(1,1), 0.2).from(Vector2(0,0))
	
	is_triggered = false
	
