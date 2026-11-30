extends Node2D

var i: int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	_draw()
	pass # Replace with function body.
		
func _draw() -> void:
	if (i<1):
		
		draw_rect(Rect2(20,1100,200,30), Color.TEAL);
		draw_rect(Rect2(275,1100,200,30), Color.TEAL);
		draw_rect(Rect2(525,1100,200,30), Color.TEAL);
		draw_rect(Rect2(775,1100,200,30), Color.TEAL);
	else:
		draw_rect(Rect2(20,1100,200,30), Color.TEAL);
		draw_rect(Rect2(275,1100,200,30), Color.TEAL);
		draw_rect(Rect2(525,1100,200,30), Color.TEAL);
		draw_rect(Rect2(775,1100,50,30), Color.TEAL);
		draw_rect(Rect2(900,1100,50,30), Color.TEAL);
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")
	pass # Replace with function body.
	


func _on_buttonsubmit_pressed() -> void:
	i+=1;
	queue_redraw()
	pass # Replace with function body.
