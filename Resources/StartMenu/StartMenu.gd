extends Node2D
@onready var my_node = $"."; #  
var debug = 0;
var my_script = "StartMenu";   

func _ready() -> void:
	var my_func = "_ready"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]"); 
	play_music();
	print_tree();
 
func play_music() -> void:
	var my_func = "play_music"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");   
	var MusicSettings = get_node_or_null("/root/MainMap/MusicSettings");
	if MusicSettings == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] MusicSettings [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] MusicSettings [FND]: ", MusicSettings.get_path() );
		MusicSettings.play_music(); 
	pass # Replace with function body. 
	
func play_click() -> void:
	var my_func = "play_click"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");   
	var SoundSettings = get_node_or_null("/root/MainMap/SoundSettings");
	if SoundSettings == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] SoundSettings [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] SoundSettings [FND]: ", SoundSettings.get_path() );
		SoundSettings.play_click_sound(); 
	pass # Replace with function body. 
	 
