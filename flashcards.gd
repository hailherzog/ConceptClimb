extends Node2D
var quest: Array = [] 
var currentIndex = 0
@onready var AskingQuestion: Label = $question
@onready var location_text: Label = $location_text
@onready var reveal: Button = $reveal_answer
@onready var left: Button = $move_left
@onready var right: Button = $move_right

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for unit in QuestionDataStructureGlobal.units:
		for question in unit:
			quest.append(question)
	AskingQuestion.text = quest[0].prompt
	location_text.text = "You are on question 1 of %d" % [quest.size() - 1]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_question() -> void:
	reveal.text = "Reveal Answer"
	AskingQuestion.text = quest[currentIndex].prompt
	location_text.text = "You are on question %d of %d" % [currentIndex + 1, quest.size() - 1]

func _on_reveal_answer_pressed() -> void:
	reveal.text = quest[currentIndex].responces[quest[currentIndex].correctIndexs[0]]

func _on_move_right_pressed() -> void:
	if (currentIndex + 1 < quest.size() - 1) :
		currentIndex = currentIndex + 1
		update_question()
	pass # Replace with function body.

func _on_move_left_pressed() -> void:
	if (currentIndex - 1 >= 0) :
		currentIndex = currentIndex - 1
		update_question()
	pass # Replace with function body.

func _on_button_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://studyinterlude.tscn")
	pass # Replace with function body.
