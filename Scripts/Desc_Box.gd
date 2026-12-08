extends Node




func _on_health_component_died() -> void:
	print(name, "Destroyed")
	queue_free()
