extends Node2D 

@onready var my_node = $"."; #  
var debug = 1;
var my_script = "SoundSettings"; 
var minutes_menu;
var sound_muted: bool = false; 
var volume_index_setting = 0; # Normal  
var old_volume_index_setting = 0; # Normal 
var sound = load("res://Resources/Sounds/Click/Yes_Button.wav");    
var volume_db_normal = 0.0;	    # Normal
var volume_db_gentle = -15.0;	# Gentle
var volume_db_soft   = -25.0;	# Soft
var volume_db_quiet  = -35.0;	# Quieter
var volume_db_silent = -50.0;	# Silent 

func _ready() -> void:
	var my_func = "_ready"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready] ");    
	var Node_ASPlayer2D = get_node_or_null("AudioStreamPlayer2D");   
	if Node_ASPlayer2D == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] AudioStreamPlayer2D [null] NOT FOUND ")
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] AudioStreamPlayer2D [FND]: ", Node_ASPlayer2D.get_path() );
		set_volume(1); 
		this_button_sound_on_or_off(true);  
 
func play_click_sound() -> void:
	var my_func = "play_click_sound"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready] ");   
	var Node_ASPlayer2D = get_node_or_null("AudioStreamPlayer2D");   
	if Node_ASPlayer2D == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] AudioStreamPlayer2D [null] NOT FOUND ")
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] AudioStreamPlayer2D [FND]: ", Node_ASPlayer2D.get_path() );

		set_volume(volume_index_setting); 
		Node_ASPlayer2D.stream = sound; 
		Node_ASPlayer2D.play();
	pass # Replace with function body. 

func this_button_sound_on_or_off(state) -> void: 
	var my_func = "this_button_sound_on_or_off"; 
	if debug == 1: 
		print("[",my_script,"][",my_func,"] Node_Button [not null] ",state); 
	var Node_ASPlayer2D = get_node_or_null("AudioStreamPlayer2D"); 
	if Node_ASPlayer2D == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] AudioStreamPlayer2D [null] NOT FOUND ")
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] AudioStreamPlayer2D [FND]:", Node_ASPlayer2D.get_path() );
			
		if state == false:
			if Node_ASPlayer2D.volume_db != volume_db_silent: 
				if old_volume_index_setting != volume_index_setting: 
					old_volume_index_setting = volume_index_setting; 
			volume_index_setting = 0; 	
			set_volume(volume_index_setting); 			 
		else:  
			set_volume(old_volume_index_setting); 
			volume_index_setting = old_volume_index_setting;


func set_volume(index) -> void:
	var my_func = "set_volume"; 
	print("[",my_script,"][",my_func,"] volume [", index, "] Old [ ", old_volume_index_setting, "] current [ ", volume_index_setting, "]" );
	var Node_ASPlayer2D = get_node_or_null("AudioStreamPlayer2D");
	old_volume_index_setting = volume_index_setting;
	volume_index_setting = index;
	match index:
		0:
			Node_ASPlayer2D.volume_db = volume_db_silent;
		1:
			Node_ASPlayer2D.volume_db = volume_db_quiet;
		2:  
			Node_ASPlayer2D.volume_db = volume_db_soft;
		3:  
			Node_ASPlayer2D.volume_db = volume_db_gentle;
		4:  
			Node_ASPlayer2D.volume_db = volume_db_normal;  
