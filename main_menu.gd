extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
<<<<<<< HEAD
	var questions = QuestionDataStructure.new()
	#loadQuestions("user://questions.txt",questions)
	#var tests = QuestionTests.new()
	#tests.run(questions)

# imports questions from file path
func loadQuestions(file_path: String,Questions: QuestionDataStructure) -> void:
	Questions.loadQuestions(file_path)

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass

=======
	#loads the questions in from the file 
	QuestionDataStructureGlobal.loadQuestions("user://questions.txt")
>>>>>>> 2e82541b4b1f570ded543ed29b9d28cb6a17421c


	#get_tree().change_scene_to_file(path to scene)
func _on_button_13_bigboss_pressed() -> void:
	print("push big finsl")
	pass # this is the big boss button

func _on_button_12_boss_3_pressed() -> void:
	print("push boss 3")
	pass # third boss button

func _on_button_10_pressed() -> void:
	GameState.selected_button = "button3"
	get_tree().change_scene_to_file("res://squid_interlude.tscn")
	pass # top squid button
	
func _on_button_9_pressed() -> void:
	GameState.selected_button = "button3"
	get_tree().change_scene_to_file("res://wizard_interlude.tscn")
	pass # top wizard button
	
func _on_button_11_pressed() -> void:
	GameState.selected_button = "button3"
	get_tree().change_scene_to_file("res://matching_interlude.tscn")
	
	pass # top match button

func _on_button_8_boss_2_pressed() -> void:
	print("boss 2")
	pass # second boss button
	
func _on_button_7_pressed() -> void:
	GameState.selected_button = "button2"
	get_tree().change_scene_to_file("res://squid_interlude.tscn")
	pass # middle squid button
	
func _on_button_6_pressed() -> void:
	GameState.selected_button = "button2"
	get_tree().change_scene_to_file("res://wizard_interlude.tscn")
	pass # middle wizard button
	
func _on_button_5_pressed() -> void:
	GameState.selected_button = "button2"
	get_tree().change_scene_to_file("res://matching_interlude.tscn")
	pass # middle match button

func _on_button_4_boss_1_pressed() -> void:
	print("boss 1 ")
	pass # first boss button

func _on_button_2_pressed() -> void:
	GameState.selected_button = "button1"
	get_tree().change_scene_to_file("res://squid_interlude.tscn")
	pass # bottom squid button
	
func _on_button_1_bottom_pressed() -> void:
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
