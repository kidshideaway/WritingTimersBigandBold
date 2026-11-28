extends Node2D

@onready var my_node = $"."; #  
var debug = 0;
var my_script = "25_minutes";   
var SoundSettings;

func _ready():
	var my_func = "_ready"; 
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
	pass;

func _on_pressed() -> void:
	var my_func = "_on_pressed"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]");   
	play_click_sound(); 
	_on_25_minutes_pressed();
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
	
func _on_25_minutes_pressed() -> void: 
	var my_func = "_on_25_minutes_pressed";
	if debug == 1: print("[",my_script,"][",my_func,"] node [clicked]"); 
	
	var Node_Timer = get_node_or_null("/root/MainMap/Timer");	
	if Node_Timer == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Node_Timer [not null]"); 
			print("Node Timer Button NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Node_Timer [FND]"); 
			print("Node Timer Button FOUND: ", Node_Timer.get_path())
			
	Node_Timer.running = false;
	Node_Timer.reset_timer();
	Node_Timer.start_time = 25 * 60 * 60;
	Node_Timer.time_remaining =  25 * 60 * 60; 
	Node_Timer.update_display(); 
	pass # Replace with function body. 


func this_button(state) -> void:
	var my_func = "this_button"; 
	var Node_Button = get_node_or_null("25_minutes");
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
	 
