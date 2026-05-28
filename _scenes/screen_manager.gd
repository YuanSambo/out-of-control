extends Node

var _screenSize : Vector2
@onready var _viewport = get_tree().root


func _ready() -> void:
	_screenSize = _getScreenSize()
	
func _getScreenSize() -> Vector2:
	return get_viewport().get_visible_rect().size

func get_random_point(margin: float = 0.0) -> Vector2:
	var size = _getScreenSize()
	
	var randomX = randf_range(margin, size.x - margin);
	var randomY = randf_range(margin, size.y - margin);
	
	return Vector2(randomX,randomY)
