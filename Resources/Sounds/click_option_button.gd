extends OptionButton 

var debug = 0;
var my_script = "click_option_button";  

func _ready() -> void:
	var my_func = "_ready"; 
	if debug == 1: print("[",my_script,"][",my_func,"]"); 
	var ClickOptionButton = get_node_or_null("/root/MainMap/Timer/HBoxContainer/BoxContainerSpacer3/ClickOptionButton"); 
	if ClickOptionButton == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] ClickOptionButton [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] ClickOptionButton [FND]", ClickOptionButton.get_path());
		ClickOptionButton.selected = 1;	
	
	var SoundSettings = get_node_or_null("/root/MainMap/SoundSettings");	
	if SoundSettings == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] SoundSettings [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] SoundSettings [FND]", SoundSettings.get_path());
		SoundSettings.set_volume(ClickOptionButton.selected); 
	
func _on_item_selected(index: int) -> void:
	var my_func = "_on_option_selected"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready] Player selected option: ", index); 
	var SoundSettings = get_node_or_null("/root/MainMap/SoundSettings");	
	if SoundSettings == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] SoundSettings [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] SoundSettings [FND]", SoundSettings.get_path()); 
		SoundSettings.set_volume(index);
		# Make another change here
 
