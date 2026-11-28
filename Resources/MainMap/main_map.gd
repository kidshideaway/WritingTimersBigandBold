extends Node2D

var debug = 1;
var my_script = "MainMap"
var Start_Screen = 1;

var Digit_0: Texture2D
var Digit_1: Texture2D
var Digit_2: Texture2D
var Digit_3: Texture2D
var Digit_4: Texture2D
var Digit_5: Texture2D
var Digit_6: Texture2D
var Digit_7: Texture2D
var Digit_8: Texture2D
var Digit_9: Texture2D 

func _ready() -> void:
	
	Digit_0 = load("res://Resources/Timer/numbers/num_0.png")
	Digit_1 = load("res://Resources/Timer/numbers/num_1.png")
	Digit_2 = load("res://Resources/Timer/numbers/num_2.png")
	Digit_3 = load("res://Resources/Timer/numbers/num_3.png")
	Digit_4 = load("res://Resources/Timer/numbers/num_4.png")
	Digit_5 = load("res://Resources/Timer/numbers/num_5.png")
	Digit_6 = load("res://Resources/Timer/numbers/num_6.png")
	Digit_7 = load("res://Resources/Timer/numbers/num_7.png")
	Digit_8 = load("res://Resources/Timer/numbers/num_8.png")
	Digit_9 = load("res://Resources/Timer/numbers/num_9.png")
	
	pass;
	
func swap_level() -> void: 
	var my_func = "swap_level"; 
	if debug == 1: print("[",my_script,"][",my_func,"] node [ready]"); 	
	
	var Scene01 = get_node_or_null("/root/MainMap/SceneBackground/TextureRect");
	var Scene02 = get_node_or_null("/root/MainMap/SceneBackground/TextureRect2");
	var Scene03 = get_node_or_null("/root/MainMap/SceneBackground/TextureRect3");
	var Scene04 = get_node_or_null("/root/MainMap/SceneBackground/TextureRect4");
	var Scene05 = get_node_or_null("/root/MainMap/SceneBackground/TextureRect5");
	var Scene06 = get_node_or_null("/root/MainMap/SceneBackground/TextureRect6");
	var Scene07 = get_node_or_null("/root/MainMap/SceneBackground/TextureRect7");
	var Scene08 = get_node_or_null("/root/MainMap/SceneBackground/TextureRect8"); 
	
	Start_Screen = Start_Screen +1;
	if Start_Screen == 1:
		$Screen_Number.texture = Digit_1;
		Scene01.visible = true;
		Scene02.visible = false;
		Scene03.visible = false;
		Scene04.visible = false;
		Scene05.visible = false;
		Scene06.visible = false; 
		Scene07.visible = false; 
		Scene08.visible = false;  
	elif Start_Screen == 2: 
		$Screen_Number.texture = Digit_2;
		Scene01.visible = false;
		Scene02.visible = true;
		Scene03.visible = false;
		Scene04.visible = false;
		Scene05.visible = false;
		Scene06.visible = false; 
		Scene07.visible = false; 
		Scene08.visible = false;  
	elif Start_Screen == 3:
		$Screen_Number.texture = Digit_3;
		Scene01.visible = false;
		Scene02.visible = false;
		Scene03.visible = true;
		Scene04.visible = false;
		Scene05.visible = false;
		Scene06.visible = false; 
		Scene07.visible = false; 
		Scene08.visible = false;  
	elif Start_Screen == 4:
		$Screen_Number.texture = Digit_4;
		Scene01.visible = false;
		Scene02.visible = false;
		Scene03.visible = false;
		Scene04.visible = true;
		Scene05.visible = false;
		Scene06.visible = false; 
		Scene07.visible = false; 
		Scene08.visible = false;  
	elif Start_Screen == 5:
		$Screen_Number.texture = Digit_5;
		Scene01.visible = false;
		Scene02.visible = false;
		Scene03.visible = false;
		Scene04.visible = false;
		Scene05.visible = true;
		Scene06.visible = false; 
		Scene07.visible = false; 
		Scene08.visible = false;  
	elif Start_Screen == 6:
		$Screen_Number.texture = Digit_6;
		Scene01.visible = false;
		Scene02.visible = false;
		Scene03.visible = false;
		Scene04.visible = false;
		Scene05.visible = false;
		Scene06.visible = true; 
		Scene07.visible = false; 
		Scene08.visible = false;  
	elif Start_Screen == 7:
		$Screen_Number.texture = Digit_7;
		Scene01.visible = false;
		Scene02.visible = false;
		Scene03.visible = false;
		Scene04.visible = false;
		Scene05.visible = false;
		Scene06.visible = false; 
		Scene07.visible = true; 
		Scene08.visible = false;  
	elif Start_Screen == 8:
		$Screen_Number.texture = Digit_8;
		Scene01.visible = false;
		Scene02.visible = false;
		Scene03.visible = false;
		Scene04.visible = false;
		Scene05.visible = false;
		Scene06.visible = false; 
		Scene07.visible = false; 
		Scene08.visible = true;  
	else:
		Start_Screen = 1;
		$Screen_Number.texture = Digit_1;
		Scene01.visible = true
		Scene02.visible = false;
		Scene03.visible = false;
		Scene04.visible = false;
		Scene05.visible = false;
		Scene06.visible = false; 
		Scene07.visible = false; 
		Scene08.visible = false;  

	
