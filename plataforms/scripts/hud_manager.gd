extends Control

@onready var control: Control = $"." as Label
@onready var coins_counter: Label = $container/coins_container/coins_counter as Label
@onready var time_counter: Label = $container/timer_container/time_counter as Label
@onready var score_counter: Label = $"container/score container/score_counter" as Label
@onready var life_counter: Label = $container/life_container/life_counter as Label
@onready var clock_timer: Timer = $clock_timer as Timer;

var minutes = 0;
var seconds = 0;

@export_range(0,5) var defaults_minutes := 1;
@export_range(0,59) var defaults_seconds := 0;

signal  time_is_up();
	

func _ready():
	coins_counter.text = str("%04d" % Globals.coins);
	score_counter.text = str("%06d" % Globals.score);
	life_counter.text = str("%02d" % Globals.player_life);
	time_counter.text = str("%02d" % defaults_minutes) +":"+ str("%02d" % defaults_seconds);
	_reset_clock_timer()
	
	pass
	
func _process(delta: float): 
	coins_counter.text = str("%04d" % Globals.coins);
	score_counter.text = str("%06d" % Globals.score);
	life_counter.text = str("%02d" % Globals.player_life);
	
	if minutes == 0 and seconds == 0:
		emit_signal("time_is_up");
		

func _on_clock_timer_timeout() -> void:
	if seconds == 0:
		if minutes > 0:
			minutes -= 1;
			seconds = 60
	seconds -= 1
	
	time_counter.text = str("%02d" % minutes) +":"+ str("%02d" % seconds);
	

func  _reset_clock_timer():
	minutes = defaults_minutes;
	seconds = defaults_seconds;
