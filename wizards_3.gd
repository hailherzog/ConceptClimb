extends Control
var ele_color : Color = Color.WEB_GREEN
var quest: Array = [] 
@onready var AskingQuestion: Label = $AskingQuestion
@onready var firstAns: Button = $TopRight
@onready var secAns: Button = $TopLeft
@onready var thirdAns: Button = $BottomRight
@onready var fourthAns: Button = $BottomLeft
var CurrentQuestion: Question
var currentIndex = null 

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

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_question() -> void: 
	if currentIndex == null: 
		currentIndex = 0
		CurrentQuestion = quest[currentIndex]
	else :
		currentIndex += 1
		if currentIndex == quest.size() - 1: 
			quest.clear()
			get_tree().change_scene_to_file("res://WinnerWinnerChickenDinner.tscn")
			return
		CurrentQuestion = quest[currentIndex]
	AskingQuestion.text = CurrentQuestion.prompt
	var resp = CurrentQuestion.responces
	firstAns.text = resp[0]
	secAns.text = resp[1]
	thirdAns.text = resp[2]
	fourthAns.text = resp[3]

func _draw() -> void:
	draw_circle(Vector2(708,690), 20, ele_color)
	draw_circle(Vector2(409,175), 20, ele_color)
	draw_circle(Vector2(313,468), 30, ele_color)
	draw_circle(Vector2(589,250), 30, ele_color)
	draw_circle(Vector2(428,325), 50, ele_color)
	draw_circle(Vector2(550,723), 80, ele_color)
	draw_circle(Vector2(584,534), 70, ele_color)
	draw_circle(Vector2(674,927), 50, ele_color)
	draw_circle(Vector2(368,834), 50, ele_color)
	draw_circle(Vector2(554,957), 110, ele_color)
	draw_circle(Vector2(484,869), 110, ele_color)
	draw_circle(Vector2(371,949), 110, ele_color)
	draw_circle(Vector2(401,640), 90, ele_color)
	
	pass # Replace with function body.

func is_wrong() -> void: 
	ele_color = Color.CRIMSON
	queue_redraw()

func is_right() -> void: 
	ele_color = Color.WEB_GREEN
	queue_redraw()
	set_question()

func _on_top_right_pressed() -> void:
	if 0 in CurrentQuestion.correctIndexs:
		is_right()
	else: 
		is_wrong()
	pass # Replace with function body.

func _on_top_left_pressed() -> void:
	if 1 in CurrentQuestion.correctIndexs:
		is_right()
	else: 
		is_wrong()
	pass # Replace with function body.

func _on_bottom_right_pressed() -> void:
	if 2 in CurrentQuestion.correctIndexs:
		is_right()
	else: 
		is_wrong()
	pass # Replace with function body.

func _on_bottom_left_pressed() -> void:
	if 3 in CurrentQuestion.correctIndexs:
		is_right()
	else: 
		is_wrong()
	pass # Replace with function body.

func _on_button_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")
