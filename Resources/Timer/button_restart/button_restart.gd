extends Node2D

@onready var my_node = $"."; #  
var debug = 0;
var my_script = "button_restart";    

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
	resart_timer();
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
  
			
func resart_timer() -> void:
	var my_func = "resart_timer";
	var Node_Timer = get_node_or_null("/root/MainMap/Timer");
	Node_Timer.stop_timer();
	Node_Timer.reset_timer();
	Node_Timer.time_remaining = Node_Timer.start_time;
	Node_Timer.start_timer();
	if debug == 1: print("[",my_script,"][",my_func,"] Node_Timer [not null]");	 


func this_button(state) -> void:
	var my_func = "this_button"; 
	var Node_Button = get_node_or_null("button_restart");
	if Node_Button == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Button NOT FOUND [null] ",state);  
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] Button [FND]", Node_Button.get_path(),"] Button [disabled]",state); 
		Node_Button.disabled = state;
	 
