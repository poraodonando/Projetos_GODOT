extends Control

@onready var start_btn: Button = $MarginContainer/HBoxContainer/VBoxContainer/start_btn
@onready var credit_btn: Button = $MarginContainer/HBoxContainer/VBoxContainer/credit_btn
@onready var quit_btn: Button = $MarginContainer/HBoxContainer/VBoxContainer/quit_btn




func _on_start_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://Fases/fase_1.tscn")


func _on_credit_btn_pressed() -> void:
	pass # Replace with function body.


func _on_quit_btn_pressed() -> void:
	get_tree().quit()
