extends Control

var first
var second
var questions = []
var promptbuttons 
var answerbuttons 
var mappings = {}
var unit = -1
var correct = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	promptbuttons = [$"VBoxContainer/Question 1",$"VBoxContainer/Question 2",$"VBoxContainer/Question 3",$"VBoxContainer/Question 4"]
	answerbuttons = [$"VBoxContainer2/Answer 1",$"VBoxContainer2/Answer 2",$"VBoxContainer2/Answer 3",$"VBoxContainer2/Answer 4"]

	var answerSlots = range(0,4)
	questions = QuestionDataStructureGlobal.getQuestions(4,unit)
	#select and apply questions
	for i in range(0,questions.size()):
		var prompt = questions[i].prompt
		var answer = questions[i].responces[questions[i].correctIndexs[0]]
		mappings.set(prompt,answer)
		#set button text
		promptbuttons[i].text = prompt
		
		#pick answer text and location
		var answerLocation = answerSlots.pick_random()
		answerSlots.erase(answerLocation)
		answerbuttons[answerLocation].text = answer
		
	for i in range(questions.size(),4):
		promptbuttons[i].visible = false
		correct+=1
	for i in answerSlots:
		answerbuttons[i].visible = false

func _on_button_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")
	pass # Replace with function body.
	
func _on_question_1_pressed() -> void:
	print("question 1 pressed")
	_check($"VBoxContainer/Question 1")
	pass # bottom match button
	
func _on_question_2_pressed() -> void:
	print("question 2 pressed")
	_check($"VBoxContainer/Question 2")
	pass # Replace with function body.


func _on_question_3_pressed() -> void:
	print("question 3 pressed")
	_check($"VBoxContainer/Question 3")
	pass # Replace with function body.


func _on_question_4_pressed() -> void:
	print("question 4 pressed")
	_check($"VBoxContainer/Question 4")
	pass # Replace with function body.


func _on_answer_1_pressed() -> void:
	print("answer 1 pressed")
	_check($"VBoxContainer2/Answer 1")
	pass # Replace with function body.


func _on_answer_2_pressed() -> void:
	print("answer 2 pressed")
	_check($"VBoxContainer2/Answer 2")
	pass # Replace with function body.


func _on_answer_3_pressed() -> void:
	print("answer 3 pressed")
	_check($"VBoxContainer2/Answer 3")
	pass # Replace with function body.


func _on_answer_4_pressed() -> void:
	print("answer 4 pressed")
	_check($"VBoxContainer2/Answer 4")
	pass # Replace with function body.
	
	
func _check(button: Button) -> void:
	if promptbuttons.find(button)!=-1:
		if first != null:
			first.modulate = Color.WHITE
		first = button
		first.modulate = Color.CHARTREUSE
	else:
		if second != null:
			second.modulate = Color.WHITE
		second = button
		second.modulate = Color.CHARTREUSE
	
	if first != null && second != null:
		if mappings[first.text]==second.text:
			first.visible = false
			second.visible = false
			correct+=1
			if correct>=4:
				get_tree().change_scene_to_file("res://WinnerWinnerChickenDinner.tscn")
		else:
			first.modulate = Color.WHITE
			second.modulate = Color.WHITE
			first = null
			second = null
			
		first = null
		second = null
			
	
	pass # Replace with function body.
