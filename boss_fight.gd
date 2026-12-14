extends Control

var n = 0;
var questions = []
var question: Question
var answerbuttons
var correctLocation
signal answered(is_correct: bool, btn: Button)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	answerbuttons = [$PopupPanel/Control/Answer1, $PopupPanel/Control/Answer2, 
						$PopupPanel/Control/Answer3, $PopupPanel/Control/Answer4]
	questions = QuestionDataStructureGlobal.getQuestions(4, 0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_button_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")


func _on_attack_pressed() -> void:
	$Attack.disabled = true
	
	$PopupPanel.show()
	
	question = questions[n]
	n = n + 1
	
	$PopupPanel/Control/Label.text = question.prompt
	
	var answerSlots = range(0,4)
	
	
	for i in range(0, 4) :
		var answer = question.responces[i]
		
		var answerLocation = answerSlots.pick_random()
		answerSlots.erase(answerLocation)
		answerbuttons[answerLocation].text = answer	
		
		if i == question.correctIndexs[0] :
			correctLocation = answerLocation
			
	var results = await answered
	
	var correct = results[0]
	var btn = results[1]
	
	if correct == false:
		btn.hide()
		results = await answered
		
	$PopupPanel.hide()
	btn.show()
	
	await _animation(correct)
	
	$Attack.disabled = false
	
func _hit() -> void:
	$zombiehp.value -= 33.4
	if $zombiehp.value == 0 :
		#put go to win screen here
		get_tree().change_scene_to_file("res://WinnerWinnerChickenDinner.tscn")
		
	
func _return_fire() -> void:
	$charhp.value -= 25
	if $charhp.value == 0 :
		#put go to lose screen here
		get_tree().change_scene_to_file("res://main_menu.tscn")
	
func _animation(correct: bool) -> void: 
	var tween = create_tween()
	if correct :
		$fireball.show()
		tween.tween_property($fireball, "position", Vector2(800, 684), 1.5)
		tween.tween_callback($fireball.hide)
		tween.tween_callback(_hit)
		tween.tween_interval(2)
	tween.tween_property($fireball, "position", Vector2(800, 684), 0)	
	tween.tween_callback($fireball.show)
	tween.tween_property($fireball, "position", Vector2(134, 684), 1.5)
	tween.tween_callback($fireball.hide)
	tween.tween_callback(_return_fire)
	
	await tween.finished
	
func _on_answer_1_pressed() -> void:
	if correctLocation == 0 :
		answered.emit(true, $PopupPanel/Control/Answer1)
	else :
		answered.emit(false, $PopupPanel/Control/Answer1)


func _on_answer_2_pressed() -> void:
	if correctLocation == 1 :
		answered.emit(true, $PopupPanel/Control/Answer2)
	else :
		answered.emit(false, $PopupPanel/Control/Answer2)


func _on_answer_3_pressed() -> void:
	if correctLocation == 2 :
		answered.emit(true, $PopupPanel/Control/Answer3)
	else :
		answered.emit(false, $PopupPanel/Control/Answer3)


func _on_answer_4_pressed() -> void:
	if correctLocation == 3 :
		answered.emit(true, $PopupPanel/Control/Answer4)
	else :
		answered.emit(false, $PopupPanel/Control/Answer4)
