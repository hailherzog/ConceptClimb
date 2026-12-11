extends Control

var questionsLoaded = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_first_button_pressed() -> void:
	get_tree().quit()

func _on_start_pressed() -> void:
	print("Start button pressed")
	if questionsLoaded:
		get_tree().change_scene_to_file("res://main_menu.tscn")
	

func _on_options_pressed() -> void:
	print("Options button pressed")
	QuestionDataStructureGlobal.loadQuestions("user://questions.txt")
	questionsLoaded = true
