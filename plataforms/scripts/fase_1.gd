extends Node2D

@onready var player := $player as CharacterBody2D
@onready var player_scene = preload("res://actors/player.tscn")

@onready var camera := $camera as Camera2D
@onready var control: Control = $HUD/control





# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.player = player
	Globals.player_start_position = $player_start_position

	Globals.player._follow_camera(camera)
	Globals.player.player_has_died.connect(_reload_game);
#	control.time_is_up.connect(game_over);
	
	
	#player_has_died()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _reload_game():
	await get_tree().create_timer(1.0).timeout;
	var player = player_scene.instantiate()
	add_child(player)
	Globals.player = player
	Globals.respawn_player()
	#control._reset_clock_timer()
	Globals.player._follow_camera(camera)
	Globals.player.player_has_died.connect(_reload_game);
	Globals.coins = 0;
	Globals.player_life = 3;
	Globals.score = 0; 
	
	

func game_over():
	get_tree().change_scene_to_file("res://Scenes/game_over.tscn");
	pass
