class_name CustomLogger
extends Node

var disabled: bool = true
var disabled_debug: bool = true
var disabled_error: bool = true
var disabled_warrning: bool = true


func debug(message: String) -> void:
	if disabled_debug and disabled:
		print("[DEBUG] %s" % message)

func warrning(message: String) -> void:
	if disabled_warrning and disabled:
		push_warning("[WARRNING] %s" % message)

func error(message: String) -> void:
	if disabled_error and disabled:
		push_error("[ERROR] %s" % message)
