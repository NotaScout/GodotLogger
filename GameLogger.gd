
extends Node
class_name log

'''
Takes in logger message and formats it according to type
'''

func _caller_info():
	var stack = get_stack()
	if stack.size() > 2:
		var caller = stack[2]
		return "%s:%d" % [caller.source, caller.line]
	return "unknown"
	
	
'''
Right now it is 4 level
Need to set logger level enables
'''
func debug(message):
	var loc = _caller_info()
	print_rich("[color=CYAN]LOGGER - DEBUG - %s [url=%s][%s][/url]" % [message,loc,loc])
func info(message):
	var loc = _caller_info()
	print_rich("[color=FOREST_GREEN]LOGGER - INFO - %s [url=%s][%s][/url]" % [message,loc,loc])
func warning(message):
	var loc = _caller_info()
	#push_warning("[color=YELLOW]LOGGER - WARNING - ", message)
	print_rich("[color=YELLOW]LOGGER - WARNING - %s [url=%s][%s][/url]" % [message,loc,loc])
func error(message):
	var loc = _caller_info()
	#push_error("[color=RED]LOGGER - ERROR - ", message)
	print_rich("[color=RED]LOGGER - ERROR - %s [url=%s][%s][/url]" % [message,loc,loc])

	
