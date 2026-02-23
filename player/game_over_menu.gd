extends Control
class_name GameOverMenu

func game_over() -> void:
	self.visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	self.get_tree().paused = true
	
func _on_restart_pressed() -> void:
	self.get_tree().paused = false
	self.get_tree().reload_current_scene()

func _on_quit_pressed() -> void:
	self.get_tree().quit()
