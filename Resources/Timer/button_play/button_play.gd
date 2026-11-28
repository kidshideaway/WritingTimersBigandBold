extends Node2D

@onready var my_node = $"."; #  
var debug = 0;
var my_script = "button_play";   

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
	var my_func = "_on_pressed"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [start]");   
	play_click_sound(); 
	start_timer();
	if debug == 1: print("[",my_script,"][",my_func,"] node [end]");   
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
 
func start_timer() -> void:
	var my_func = "start_timer";
	var Node_Timer = get_node_or_null("/root/MainMap/Timer");  
	if Node_Timer != null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Node_Timer [loaded]");	
		Node_Timer.start_timer();
 
func this_button(state) -> void:
	var my_func = "this_button"; 
	var Node_Button = get_node_or_null("button_play");
	if Node_Button == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Button NOT FOUND [null] ",state);  
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] Button [FND]", Node_Button.get_path(),"] Button [disabled]",state); 
		Node_Button.disabled = state;
	 
