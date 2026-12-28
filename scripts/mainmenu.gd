extends Control

func _ready() -> void:
	if WindowModeVariable.windowModeVal == 0:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
		WindowModeVariable.windowModeVal = 0
	elif WindowModeVariable.windowModeVal == 1:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		DisplayServer.window_set_size(Vector2i(1152, 648))
