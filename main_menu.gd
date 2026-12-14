extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#loads the questions in from the file 
	pass

	#get_tree().change_scene_to_file(path to scene)
func _on_button_13_bigboss_pressed() -> void:
	if GameState.un > 11||GameState.devmode:
		GameState.selected_button = "button4"
		get_tree().change_scene_to_file("res://bossinerlude.tscn")
	pass # this is the big boss button

func _on_button_12_boss_3_pressed() -> void:
<<<<<<< Updated upstream
	if GameState.un > 10||GameState.devmode:
=======
	print("oushed the button")
	
	if GameState.un > 10:
		print("got inside")
>>>>>>> Stashed changes
		GameState.selected_button = "button3"
		get_tree().change_scene_to_file("res://bossinerlude.tscn")
	pass # third boss button

func _on_button_10_pressed() -> void:
	if GameState.un > 9||GameState.devmode:
		GameState.selected_button = "button3"
		get_tree().change_scene_to_file("res://squid_interlude.tscn")
	pass # top squid button
	
func _on_button_9_pressed() -> void:
	if GameState.un > 8||GameState.devmode:
		GameState.selected_button = "button3"
		get_tree().change_scene_to_file("res://wizard_interlude.tscn")
	pass # top wizard button
	
func _on_button_11_pressed() -> void:
	if GameState.un > 7||GameState.devmode:
		GameState.selected_button = "button3"
		get_tree().change_scene_to_file("res://matching_interlude.tscn")
	
	pass # top match button

func _on_button_8_boss_2_pressed() -> void:
	if GameState.un > 6||GameState.devmode:
		GameState.selected_button = "button2"
		get_tree().change_scene_to_file("res://bossinerlude.tscn")
	pass # second boss button
	
func _on_button_7_pressed() -> void:
	if GameState.un > 5||GameState.devmode:
		GameState.selected_button = "button2"
		get_tree().change_scene_to_file("res://squid_interlude.tscn")
	pass # middle squid button
	
func _on_button_6_pressed() -> void:
	if GameState.un > 4||GameState.devmode:
		GameState.selected_button = "button2"
		get_tree().change_scene_to_file("res://wizard_interlude.tscn")
	pass # middle wizard button
	
func _on_button_5_pressed() -> void:
	if GameState.un > 3||GameState.devmode:
		GameState.selected_button = "button2"
		get_tree().change_scene_to_file("res://matching_interlude.tscn")
	pass # middle match button

func _on_button_4_boss_1_pressed() -> void:
	if GameState.un > 2||GameState.devmode:
		GameState.selected_button = "button1"
		get_tree().change_scene_to_file("res://bossinerlude.tscn")
	pass # first boss button

func _on_button_2_pressed() -> void:
<<<<<<< Updated upstream
	#if GameState.un > 1||GameState.devmode:
	GameState.selected_button = "button1"
	get_tree().change_scene_to_file("res://squid_interlude.tscn")
=======
	if GameState.un > 1:
		GameState.selected_button = "button1"
		get_tree().change_scene_to_file("res://squid_interlude.tscn")
>>>>>>> Stashed changes
	pass # bottom squid button
	
func _on_button_1_bottom_pressed() -> void:
	if GameState.un > 0||GameState.devmode:
		GameState.selected_button = "button1"
		get_tree().change_scene_to_file("res://wizard_interlude.tscn")
	pass # bottom wizard button

func _on_button_3_pressed() -> void:
	GameState.selected_button = "button1"
	get_tree().change_scene_to_file("res://matching_interlude.tscn")
	pass # bottom match button

func _on_button_quit_pressed() -> void:
	
	get_tree().change_scene_to_file("res://start_menu.tscn")
	pass # Replace with function body.

func _on_study_button_pressed() -> void:
	get_tree().change_scene_to_file("res://studyinterlude.tscn")
	pass # Replace with function body.
