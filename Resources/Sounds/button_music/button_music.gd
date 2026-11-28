extends Node2D

@onready var my_node = $"."; #  
var debug = 1;
var my_script = "button_music";   
func _ready():
	var my_func = "_ready"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]"); 
	this_button(false);     
	var SoundSettings = get_node_or_null("/root/MainMap/SoundSettings");		
	if SoundSettings == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] SoundSettings [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] SoundSettings [FND] FOUND:", SoundSettings.get_path() );
	pass;

func _on_pressed() -> void:
	var my_func = "play_click_sound"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");   
	play_click_sound(); 
	play_music_long();
	pass;

func play_click_sound() -> void:
	var my_func = "play_click_sound"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");   
	var SoundSettings = get_node_or_null("/root/MainMap/SoundSettings");		
	if SoundSettings == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] SoundSettings [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] SoundSettings [FND] FOUND:", SoundSettings.get_path() );
		SoundSettings.play_click_sound(); 	
	pass;
 
func play_music_long() -> void:
	var my_func = "play_music_long"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");   
	var MusicSettings = get_node_or_null("/root/MainMap/MusicSettings");		
	if MusicSettings == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] MusicSettings [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] MusicSettings [FND] FOUND:", MusicSettings.get_path() );
		MusicSettings.play_music_long(); 	
	pass;	

func play_music() -> void:
	var my_func = "play_music_long"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");   
	var MusicSettings = get_node_or_null("/root/MainMap/MusicSettings");		
	if MusicSettings == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] MusicSettings [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] MusicSettings [FND] FOUND:", MusicSettings.get_path() );
		MusicSettings.play_music(); 	
	pass;	
	
func this_button(state) -> void:
	var my_func = "this_button"; 
	var Node_Button = get_node_or_null("button_music");
	if Node_Button == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Button NOT FOUND [null] ",state);  
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] Button [FND]",state);
			print("Button FOUND: ", Node_Button.get_path());
	if debug == 1: 
		print("[",my_script,"][",my_func,"] Button [disabled]",state); 
	Node_Button.disabled = state;
	 
