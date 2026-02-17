extends ColorRect

var threshold = 0.0

func _process(delta: float):
	material.set("shader_parameter/threshold", threshold)
