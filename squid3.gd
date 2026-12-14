extends Node2D

var quest: Array = [] 
var dcomp: Array = []
@onready var AskingQuestion: Label = $Label
@onready var firstAns: Label = $ans1
@onready var secAns: Label = $ans2
@onready var thirdAns: Label = $ans3
@onready var fourthAns: Label = $ans4
var CurrentQuestion: Question
var currentIndex = null 
var i: int = 0
var check : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_draw()
	quest.clear()
	var index = 0
	if QuestionDataStructureGlobal.units.size() > 0:
		index = 2
	for question in QuestionDataStructureGlobal.units[index]:
		quest.append(question)
	set_question()
	pass # Replace with function body.
		
func _draw() -> void:
	if (i<1):
		
		draw_rect(Rect2(20,1100,200,30), Color.TEAL);
		draw_rect(Rect2(275,1100,200,30), Color.TEAL);
		draw_rect(Rect2(525,1100,200,30), Color.TEAL);
		draw_rect(Rect2(775,1100,200,30), Color.TEAL);
	
		
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_question() -> void: 
	if currentIndex == null: 
		currentIndex = 0
		CurrentQuestion = quest[currentIndex]
		var resp = CurrentQuestion.responces
		firstAns.text = resp[0]
		secAns.text = resp[1]
		thirdAns.text = resp[2]
		fourthAns.text = resp[3]
	else :
		currentIndex += 1
		if currentIndex == quest.size() - 1: 
			quest.clear()
			get_tree().change_scene_to_file("res://main_menu.tscn")
			return
		CurrentQuestion = quest[currentIndex]
	AskingQuestion.text = CurrentQuestion.prompt
	
	
func is_wrong() -> void: 
	$CharacterBody2D.die();
	await get_tree().create_timer(1.5).timeout
	get_tree().change_scene_to_file("res://main_menu.tscn")
	#make anamation
	pass

func is_right() -> void: 
	
	if i == 1:
		firstAns.visible = false
		
	elif i==2:
		secAns.visible = false
		
	elif i==3:
		thirdAns.visible = false
		
	elif i==4:
		fourthAns.visible = false
	check+= 1
		
	if check == 4:
		get_tree().change_scene_to_file("res://WinnerWinnerChickenDinner.tscn")
	else:
		set_question();
	#s
	pass

func _on_button_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")
	pass # Replace with function body.
	


func _on_buttonsubmit_pressed() -> void:
	
	var x = $CharacterBody2D.position.x
	
	if x < 220:
		if 0 in CurrentQuestion.correctIndexs:
			i = 1
			is_right()
		else: 
			is_wrong()
	elif x < 475 && x > 219:
		if 1 in CurrentQuestion.correctIndexs:
			i=2
			is_right()
		else: 
			is_wrong()
	elif x > 474 && x < 725:
		if 2 in CurrentQuestion.correctIndexs:
			i=3
			is_right()
		else: 
			is_wrong()
	else:
		if 3 in CurrentQuestion.correctIndexs:
			i=4
			is_right()
		else: 
			is_wrong()
	pass # Replace with function body.
	
	
