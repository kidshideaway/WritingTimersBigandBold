extends Node2D

@onready var my_node = $"."; #  
var debug = 0;
var my_script = "MusicSettings"; 
var minutes_menu;
var sound_muted: bool = false; 
var volume_index_setting = 0; # Normal  
var old_volume_index_setting = 0; # Normal  
var music = load("res://Resources/Sounds/Music/space_pirates_techno.wav");  
var volume_db_normal = 0.0;	    # Normal
var volume_db_gentle = -15.0;	# Gentle
var volume_db_soft   = -25.0;	# Soft
var volume_db_quiet  = -35.0;	# Quieter
var volume_db_silent = -50.0;	# Silent 

func _ready() -> void:
	var my_func = "_ready"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");  
	var Node_ASPlayer2D = get_node_or_null("AudioStreamPlayer2D");  
	Node_ASPlayer2D.volume_db = volume_db_gentle; 
	if Node_ASPlayer2D == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Node_ASPlayer2D [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] Node_ASPlayer2D [FND] FOUND:", Node_ASPlayer2D.get_path() );
		this_button_sound_on_or_off(true);

func play_music() -> void:
	var my_func = "play_music"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");  
	var Node_ASPlayer2D = get_node_or_null("AudioStreamPlayer2D");  	
	if Node_ASPlayer2D == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Node_ASPlayer2D [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] Node_ASPlayer2D [FND] FOUND:", Node_ASPlayer2D.get_path() ); 
		set_volume(volume_index_setting); 
		Node_ASPlayer2D.stream = music; 
		Node_ASPlayer2D.play();
	pass # Replace with function body. 
	
func play_music_long() -> void:
	var my_func = "play_music_long";  
	var Node_ASPlayer2D  =  get_node_or_null("AudioStreamPlayer2D");
	if Node_ASPlayer2D == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] AudioStreamPlayer2D [null]");  
			print_tree();
		return
	else:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] AudioStreamPlayer2D [FND]: ", Node_ASPlayer2D.get_path());
			
		var RunningTimer = get_node_or_null("/root/MainMap/Timer");
		set_volume(volume_index_setting); 	
		Node_ASPlayer2D.stream = music; 
		while RunningTimer.running == true:   
			Node_ASPlayer2D.play();  			
			await get_tree().create_timer(31).timeout;
			

func stop_music() -> void:
	var my_func = "stop_music";  
	var Node_ASPlayer2D  =  get_node_or_null("AudioStreamPlayer2D");
	if Node_ASPlayer2D == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Node_ASPlayer2D [null] NOT FOUND"); 
			print_tree();
		return
	else:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Node_ASPlayer2D [FND] path [", Node_ASPlayer2D.get_path(), "]");
		Node_ASPlayer2D.stream = music; 
		Node_ASPlayer2D.stop();  	
		this_button_sound_on_or_off(false);
	
func this_button_sound_on_or_off(state) -> void:
	var my_func = "this_button_sound_on_or_off"; 
	var Node_ASPlayer2D = get_node_or_null("AudioStreamPlayer2D");
	if Node_ASPlayer2D == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Node_ASPlayer2D [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] Node_ASPlayer2D [FND] path:", Node_ASPlayer2D.get_path() );
				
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
			
