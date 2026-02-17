extends Area2D

var is_active = false
@onready var anim: AnimatedSprite2D = $anim
@onready var marker_2d: Marker2D = $Marker2D


func _on_body_entered(body: Node2D) -> void:
	if body.name != "player" or is_active:
		return
	activate_checkpoint()
	
	pass # Replace with function body.

func activate_checkpoint():
	Globals.current_checkpoint =  marker_2d
	anim.play("raizing")
	is_active = true
	


func _on_anim_animation_finished() -> void:
	if anim.animation == "raizing":
		anim.play("checked")
