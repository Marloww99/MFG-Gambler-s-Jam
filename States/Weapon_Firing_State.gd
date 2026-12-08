extends WeaponState

func _on_firing_state_entered() -> void:
	if not weapon_controller:
		return
	
	#fire weapon
	weapon_controller.fire_weapon()

func _on_firing_state_physics_processing(delta: float) -> void:
	if not weapon_controller:
		return
		
		#check ammo
	if weapon_controller.current_ammo <=0:
		weapon_controller.weapon_state_chart.send_event("onEmpty")
		return
		
		#return to Idle
	weapon_controller.weapon_state_chart.send_event("onIdle")
