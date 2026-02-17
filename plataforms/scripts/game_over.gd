extends Control


func _ready():
	Globals.coins = 0;
	Globals.player_life = 3;
	Globals.score = 0; 

func _on_restart_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://prefabs/title_screen.tscn")


func _on_quite_btn_pressed() -> void:
	get_tree().quit()
