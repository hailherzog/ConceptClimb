extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_button_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")


func _on_attack_pressed() -> void:
	$Attack.disabled = true
	
	$fireball.show()
	var tween = create_tween()
	tween.tween_property($fireball, "position", Vector2(800, 684), 1.5)
	tween.tween_callback($fireball.hide)
	tween.tween_callback(_hit)
	tween.tween_interval(2)
	tween.tween_callback($fireball.show)
	tween.tween_property($fireball, "position", Vector2(134, 684), 1.5)
	tween.tween_callback($fireball.hide)
	tween.tween_callback(_return_fire)
	
	await tween.finished
	$Attack.disabled = false
	
func _hit() -> void:
	$zombiehp.value -= 20
	
func _return_fire() -> void:
	$charhp.value -= 20
	
