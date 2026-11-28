extends Node2D
@onready var my_node = $"."; #  
var debug = 1;
var my_script = "button_start";   
var SoundSettings; 
var StartMenu;

func _ready():
	var my_func = "_ready"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");  
	this_button(false);  	   
	SoundSettings = get_node_or_null("/root/MainMap/SoundSettings");
	pass;
 
func _on_pressed() -> void:
	var my_func = "_on_pressed"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");   	
	play_click_sound(); 
	StartMenu = get_node_or_null("/root/MainMap/StartMenu");
	StartMenu.visible = false;
	pass # Replace with function body. 

func play_click_sound() -> void:
	var my_func = "play_click_sound"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready] ", SoundSettings); 	
	SoundSettings = get_node_or_null("/root/MainMap/SoundSettings");
	if SoundSettings == null:
		if debug == 1: print("[",my_script,"][",my_func,"] not ready, initiate again ", SoundSettings);  
	else:
		if debug == 1: print("[",my_script,"][",my_func,"] read (playing sound) ", SoundSettings); 
		SoundSettings.play_click_sound();
	pass # Replace with function body. 

func this_button(state) -> void:
	var my_func = "this_button"; 
	var Node_Button = get_node_or_null("button_start");
	if Node_Button == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Button NOT FOUND [null] ",state);  
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] Button [FND] ",state);
			print("Button FOUND: ", Node_Button.get_path());
	if debug == 1: 
		print("[",my_script,"][",my_func,"] Button [disabled] ",state); 
	Node_Button.disabled = state;
	 
