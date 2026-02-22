extends Control

func _draw() -> void:
	self.draw_circle(Vector2.ZERO, 4.0, Color.DIM_GRAY)
	self.draw_circle(Vector2.ZERO, 3.0, Color.WHITE)
	
	self.draw_line(Vector2(12, 0), Vector2(20, 0), Color.WHITE, 2.0)
	self.draw_line(Vector2(-12, 0), Vector2(-20, 0), Color.WHITE, 2.0)
	self.draw_line(Vector2(0, 12), Vector2(0, 20), Color.WHITE, 2.0)
	self.draw_line(Vector2(0, -12), Vector2(0, -20), Color.WHITE, 2.0)
