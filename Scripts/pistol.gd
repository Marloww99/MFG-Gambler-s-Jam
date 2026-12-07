extends Node3D

@onready var aim_ray = $"../../../../RayCast3D"
@onready var gun_anim = $AnimationPlayer

@export var p_damage = 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		gun_anim.play("Temp_Knock")
