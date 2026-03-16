extends Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var logger_script = preload("res://GameLogger.gd")
	
	var logger = logger_script.new()
	
	get_tree().root.call_deferred("add_child", logger)
	
	logger.name = "Log"
	logger.debug("this is a debug message")
	logger.info("this is an info message")
	logger.warning("this is a warning message")
	logger.error("this is an error message")
	pass
