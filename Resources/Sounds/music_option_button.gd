extends OptionButton

var debug = 0;
var my_script = "music_option_button";   

func _ready() -> void:
	var my_func = "_ready"; 
	if debug == 1: print("[",my_script,"][",my_func,"]");
	var MusicOptionButton = get_node_or_null("/root/MainMap/Timer/HBoxContainer/BoxContainerSpacer4/MusicOptionButton"); 
	if MusicOptionButton == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] MusicOptionButton [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] MusicOptionButton [FND]", MusicOptionButton.get_path());
		MusicOptionButton.selected = 1;  

	var MusicSettings = get_node_or_null("/root/MainMap/MusicSettings");	
	if MusicSettings == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] MusicSettings [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] MusicSettings [FND]", MusicSettings.get_path());
		MusicSettings.set_volume(MusicOptionButton.selected);	
	
func _on_item_selected(index: int) -> void:
	var my_func = "_on_option_selected"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready] Player selected option: ", index); 
	var MusicSettings = get_node_or_null("/root/MainMap/MusicSettings");	
	if MusicSettings == null:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] MusicSettings [null] NOT FOUND")
			print_tree();
		return
	else:
		if debug == 1: 
			print("[",my_script,"][",my_func,"] MusicSettings [FND]", MusicSettings.get_path());
		MusicSettings.set_volume(index);
		# Make another change here
 
