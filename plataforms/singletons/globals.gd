extends Node
### NEWS SIGNAL
signal coins_updated
signal score_updated
signal life_updated
signal  boss_defeated

var coins := 0;
var score := 0;
var player_life := 3;

var player = null
var current_checkpoint = null
var player_start_position = null

func respawn_player():
	if current_checkpoint != null:
		player.position = current_checkpoint.global_position
	else:
		player.global_position = player_start_position.global_position
	
func go_start():
	player.global_position = player_start_position.global_position
