extends Area2D

var coins := 1

@onready var coin_sfx: AudioStreamPlayer = $coin_sfx

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	$anima.play("colect");
	coin_sfx.play()
	
	#Evita a colisão dupla de moedas
	await $collision.call_deferred("queue_free");
	Globals.coins += coins;
	if Globals.coins >= 10:
		Globals.player_life += 1
		Globals.coins -= 10
#	print("MOEDAS: ", Globals.coins);
	

func _on_anima_animation_finished() -> void:
	queue_free();
