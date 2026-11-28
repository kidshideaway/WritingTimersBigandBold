extends Node2D

@onready var my_node = $"."; #  
var debug = 1;
var my_script = "button_sound";  
var sound_muted: bool = false; 
var volume_db_setting = 0.0; # Normal 
var sound = load("res://Resources/Sounds/Click/Yes_Button.wav"); 
var volume_db_normal = 0.0;	    # Normal
var volume_db_gentle = -3.0;	# Gentle
var volume_db_soft   = -6.0;	# Soft
var volume_db_quiet  = -12.0;	# Quieter
var volume_db_silent = -80.0;	# Silent
var SoundSettings;
var Node_Button;
 
func _ready():
	var my_func = "_ready"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");   
	this_button(false);   
	SoundSettings = get_node_or_null("/root/MainMap/SoundSettings");		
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
	_on_mute_all_button_pressed(true);
	pass;

func play_click_sound() -> void:
	var my_func = "play_click_sound"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");   
	SoundSettings = get_node_or_null("/root/MainMap/SoundSettings");		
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
	
func _on_mute_all_button_pressed(state) -> void:	
	var my_func = "_on_mute_all_button_pressed"; 
	SoundSettings = get_node_or_null("/root/MainMap/SoundSettings");	
	if SoundSettings == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] SoundSettings [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] SoundSettings [FND] FOUND:", SoundSettings.get_path() );
		SoundSettings.this_button_sound_on_or_off(state); 

func this_button(state) -> void:
	var my_func = "this_button"; 
	Node_Button = get_node_or_null("button_sound");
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
	 
