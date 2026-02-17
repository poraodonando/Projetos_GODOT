extends CharacterBody2D

const  box_pieces = preload("res://prefabs/block_pieces.tscn")
const coin_instance = preload("res://prefabs/coin_rigid.tscn")

@onready var animation_player := $anima as AnimationPlayer
@onready var spanw_coin := $spanw_coin as Marker2D

@export var pieces : PackedStringArray
@export var hitpoints := 3

@onready var hit_block_sfx: AudioStreamPlayer = $hit_block_sfx

var impulse := 200

func  break_sprite():
	for piece in pieces.size():
		var piece_instance = box_pieces.instantiate()
		get_parent().add_child(piece_instance)
		piece_instance.get_node("texture").texture = load(pieces[piece])
		piece_instance.global_position = global_position
		piece_instance.apply_impulse(Vector2(randi_range(impulse,-impulse),randi_range(-impulse,-impulse)))
	queue_free();
		

func create_coin():
	var coin = coin_instance.instantiate()
	get_parent().call_deferred("add_child", coin)
	coin.global_position = spanw_coin.global_position;
	coin.apply_impulse(Vector2(randi_range(-50,50),-300))
