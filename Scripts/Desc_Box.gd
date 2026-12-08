extends StaticBody3D

func _ready() -> void:
	print("RECEIVER SCRIPT IS LOADED")


func _on_health_component_died() -> void:
	print(name, "Destroyed")
	queue_free()
