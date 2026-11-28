extends Node2D

@onready var my_node = $"."; #  
var debug = 0;
var my_script = "button_exit";   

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
			print("[",my_script,"][",my_func,"] SoundSettings [FND]:", SoundSettings.get_path() );
	pass;
	
func _on_pressed() -> void:
	var my_func = "_on_pressed"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");   	
	play_click_sound();
	get_tree().quit();
	pass # Replace with function body.  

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
			print("[",my_script,"][",my_func,"] SoundSettings [FND]:", SoundSettings.get_path() );
		SoundSettings.play_click_sound(); 	
	pass;

func this_button(state) -> void:
	var my_func = "this_button"; 
	var Node_Button = get_node_or_null("button_exit");
	if Node_Button == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Button NOT FOUND [null] ",state);  
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] Button [FND]", Node_Button.get_path(),"] Button [disabled]",state); 
		Node_Button.disabled = state;
	 
