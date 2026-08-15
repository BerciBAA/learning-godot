extends Node

@export var enabled: bool = false

func debug(message: String) -> void:
	if enabled:
		print("[DEBUG]: ", message)
		
func warn(message: String) -> void:
	push_warning(message)
	
func error(message: String) -> void:
	push_error(message)
