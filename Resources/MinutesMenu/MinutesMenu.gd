extends Node2D

var debug = 1;
var demo_state = false; 
var my_script = "MinutesMenu";

func _ready() -> void:
	if(demo_state == true):
		is_demo(demo_state);
	pass
	
func is_demo(state) -> void:
	var my_func = "is_demo"; 	 
	var _5_minutes = get_node_or_null("/root/MainMap/MinutesMenu/VBoxContainer/BoxContainer/5_minutes");
	var _10_minutes = get_node_or_null("/root/MainMap/MinutesMenu/VBoxContainer/BoxContainer2/10_minutes");
	var _20_minutes = get_node_or_null("/root/MainMap/MinutesMenu/VBoxContainer/BoxContainer3/20_minutes");
	var _25_minutes = get_node_or_null("/root/MainMap/MinutesMenu/VBoxContainer/BoxContainer4/25_minutes");
	var _30_minutes = get_node_or_null("/root/MainMap/MinutesMenu/VBoxContainer/BoxContainer5/30_minutes");
	var _45_minutes = get_node_or_null("/root/MainMap/MinutesMenu/VBoxContainer/BoxContainer6/45_minutes");
	
	if _5_minutes == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Button NOT FOUND [null] ",state);  
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] _5_minutes [FND] state:", state, "[path]", _5_minutes.get_path()); 
		_5_minutes.this_button(false);

	if _10_minutes == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Button NOT FOUND [null] ",state);  
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] _10_minutes [FND] state:", state, "[path]", _10_minutes.get_path()); 
		_10_minutes.this_button(true);

	if _20_minutes == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Button NOT FOUND [null] ",state);  
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] _20_minutes [FND] state:", state, "[path]", _20_minutes.get_path()); 
		_20_minutes.this_button(true);

	if _25_minutes == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Button NOT FOUND [null] ",state);  
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] _25_minutes [FND] state:", state, "[path]", _25_minutes.get_path()); 
		_25_minutes.this_button(true);

	if _30_minutes == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Button NOT FOUND [null] ",state);  
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] _30_minutes [FND] state:", state, "[path]", _30_minutes.get_path()); 
		_30_minutes.this_button(true);

	if _45_minutes == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] Button NOT FOUND [null] ",state);  
			print_tree();
		return
	else:
		if debug == 1:
			print("[",my_script,"][",my_func,"] _45_minutes [FND] state:", state, "[path]", _45_minutes.get_path()); 
		_45_minutes.this_button(true);
