extends Node2D

var debug: int = 0;  
var my_script = "timer";
var sound_muted: bool = false; 
var volume_db_setting = 0.0; # Normal  

@export var start_time: int = 18000; 
@export var time_remaining: float = 0.0

var time_processing: int = 0;
var running: bool = false;

@onready var restart_button: BaseButton = $HBoxContainer2/BoxContainer11/RestartButton/button_restart

var delta_if_60frames = 0.0167;
var delta_if_30frames = 0.0333;
var fps: int = 0;

var Digit_0: Texture2D
var Digit_1: Texture2D
var Digit_2: Texture2D
var Digit_3: Texture2D
var Digit_4: Texture2D
var Digit_5: Texture2D
var Digit_6: Texture2D
var Digit_7: Texture2D
var Digit_8: Texture2D
var Digit_9: Texture2D

var minutes: int = 0;  
var minute_10: int = 0;
var minute_01: int = 0; 
@onready var minutes_tens_text: TextureRect = $HBoxContainer/BoxContainer/M_TENS
@onready var minutes_ones_text: TextureRect = $HBoxContainer/BoxContainer2/M_ONES

var seconds: int = 0; 
var second_10: int = 0;
var second_01: int = 0;
@onready var seconds_tens_text: TextureRect = $HBoxContainer/BoxContainer4/S_TENS
@onready var seconds_ones_text: TextureRect = $HBoxContainer/BoxContainer5/S_ONES

var miliseconds: int = 0;
var milisecond_10: int = 0;
var milisecond_01: int = 0;
@onready var miliseconds_tens_text: TextureRect = $HBoxContainer/BoxContainer7/MS_TENS
@onready var miliseconds_ones_text: TextureRect = $HBoxContainer/BoxContainer8/MS_ONES

func _ready() -> void:
	
	Digit_0 = load("res://Resources/Timer/numbers/num_0.png")
	Digit_1 = load("res://Resources/Timer/numbers/num_1.png")
	Digit_2 = load("res://Resources/Timer/numbers/num_2.png")
	Digit_3 = load("res://Resources/Timer/numbers/num_3.png")
	Digit_4 = load("res://Resources/Timer/numbers/num_4.png")
	Digit_5 = load("res://Resources/Timer/numbers/num_5.png")
	Digit_6 = load("res://Resources/Timer/numbers/num_6.png")
	Digit_7 = load("res://Resources/Timer/numbers/num_7.png")
	Digit_8 = load("res://Resources/Timer/numbers/num_8.png")
	Digit_9 = load("res://Resources/Timer/numbers/num_9.png")
	 
	UpdateVisual(0, minutes_tens_text); 
	UpdateVisual(0, minutes_ones_text);
	
	UpdateVisual(0, seconds_tens_text); 
	UpdateVisual(0, seconds_ones_text);
	
	UpdateVisual(0, miliseconds_tens_text); 
	UpdateVisual(0, miliseconds_ones_text);
	
	time_remaining = start_time;
	if debug == 1:
		print("time_remaining:" + str(time_remaining) );
		print("start_time:" + str(start_time) );
	update_display(); 
	running = false;
	fps = Engine.get_frames_per_second();


func _reset() -> void:
	minutes = 0;  
	minute_10 = 0;
	minute_01  = 0;  
	seconds = 0; 
	second_10 = 0;
	second_01 = 0; 
	miliseconds = 0;
	milisecond_10  = 0;
	milisecond_01 = 0;
	
	
func _process(delta: float) -> void:
	if debug == 1:
		print("time_remaining:" + str(time_remaining) );
	if running == true:		
		time_remaining = maxf(0.0, time_remaining - delta * 60.0)
		if time_remaining <= 0.0:
			running = false;
			restart_button.disabled = true
			timer_end();
	update_display();


func update_display() -> void:
	if debug == 1:
		print("time_remaining:" + str(time_remaining) );	
	var display_ticks := ceili(time_remaining)
	minutes = display_ticks / (60 * 60);
	time_processing = display_ticks % (60 * 60);
	seconds = time_processing / 60;
	miliseconds = time_processing % 60;

	minute_10 = minutes / 10;
	UpdateVisual(minute_10, minutes_tens_text); 
	minute_01 = minutes % 10;
	UpdateVisual(minute_01, minutes_ones_text); 

	second_10 = seconds / 10;
	UpdateVisual(second_10, seconds_tens_text); 
	second_01 = seconds % 10;
	UpdateVisual(second_01, seconds_ones_text); 
	
	milisecond_10 = miliseconds / 10;  
	UpdateVisual(milisecond_10, miliseconds_tens_text); 
	milisecond_01 = miliseconds % 10;  
	UpdateVisual(milisecond_01, miliseconds_ones_text); 
	
	
func UpdateVisual(number, UPDATEME) -> void:
	
	match number:
		0:
			UPDATEME.texture = Digit_0
		1:
			UPDATEME.texture = Digit_1
		2:
			UPDATEME.texture = Digit_2
		3:
			UPDATEME.texture = Digit_3
		4:
			UPDATEME.texture = Digit_4
		5:
			UPDATEME.texture = Digit_5
		6:
			UPDATEME.texture = Digit_6
		7:
			UPDATEME.texture = Digit_7
		8:
			UPDATEME.texture = Digit_8
		9:
			UPDATEME.texture = Digit_9
		_:
			UPDATEME.texture = Digit_0
			

func start_timer() -> void:
	if time_remaining <= 0.0:
		return
	running = true
	restart_button.disabled = false
	update_display();
	

func stop_timer() -> void:
	running = false
	update_display();

func reset_timer() -> void:
	time_remaining = start_time
	running = false 
	update_display(); 

func timer_end() -> void:
	var my_func = "timer_end"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node []");   	
	var SoundSettings = get_node_or_null("/root/MainMap/SoundSettings");	
	if SoundSettings == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] SoundSettings [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] SoundSettings [FND]", SoundSettings.get_path());
  	 
		for i in range(0, 5):
			SoundSettings.play_click_sound();
			await get_tree().create_timer(2).timeout;

	await get_tree().create_timer(2).timeout;
	var MainMap = get_node_or_null("/root/MainMap");
	MainMap.swap_level();
	
	pass # Replace with function body. 
