extends RefCounted
class_name AnimWait

static func play(controller: AnimationController, time: int, current_step: Step) -> void:
	print("WAIR ANIMATTION CALLED")
	controller.clear_visuals()

	# -------------------
	# CONTEXT + VISUEL
	# -------------------
	if current_step.dependency.is_empty():
		return

	var prev_step = current_step.dependency[0]
	var action = prev_step.actions[0]

	if not action.has("container"):
		return

	var container = action.container
	var empty_container : bool = container.ingredients.is_empty()

	# background
	if controller.is_pan(container) or controller.is_pot(container):
		controller.show_stove()
	else:
		controller.show_counter()

	var offset = controller.get_tool_center_offset(container.name)

	var target = controller.counter_center_point.position
	if controller.is_pan(container) or controller.is_pot(container):
		target = controller.stove_pan_point.position

	var final_pos = target - offset

	# -------------------
	# CONTAINER
	# -------------------
	var node := Sprite2D.new()
	var name := String(container.name).to_lower()
	var path := "res://Assets/Tools/%s.png" % name

	if ResourceLoader.exists(path):
		node.texture = load(path)

	node.centered = true
	node.scale = Vector2(0.4, 0.4)
	node.flip_v = true
	node.z_index = 10
	node.position = final_pos

	controller.fx_layer.add_child(node)

	# -------------------
	# INGREDIENTS
	# -------------------
	if not empty_container:
		node.position = target - offset
		controller.spawn_container_content(container, target)

	controller.current_loop_node = node

	# -------------------
	# TIMER EXISTANT ?
	# -------------------
	var timer_data = controller.cooking.get_timer_for_step(current_step)

	if timer_data != null:
		var remaining = max(timer_data.end_time - Time.get_unix_time_from_system(), 0)
	
		# 🔥 timer fini → cacher UI
		if remaining <= 0:
			controller.timeControl.visible = false
			controller.cooking.set_blocked(false)
			return
	
		controller.timeControl.visible = true
		controller.timer.max_value = timer_data.duration
		controller.timer.value = floor(remaining)
	
		if timer_data.blocking:
			controller.cooking.set_blocked(true)
		else:
			controller.cooking.set_blocked(false)
	
		return

	# -------------------
	# DEJA INITIALISE MAIS PLUS DE TIMER
	# → timer fini / consommé / effacé
	# → surtout NE PAS en recréer un
	# -------------------
	if current_step.has_meta("wait_initialized"):
		controller.timeControl.visible = false
		controller.cooking.set_blocked(false)
		return

	# -------------------
	# PREMIERE FOIS
	# -------------------
	current_step.set_meta("wait_initialized", true)

	controller.cooking.start_wait_timer(current_step, time)

	controller.timeControl.visible = true
	controller.timer.max_value = time
	controller.timer.value = time

	if time < 10:
		controller.cooking.set_blocked(true)
		return
	var timer = controller.get_tree().create_timer(3.0)
	await timer.timeout
	
	if controller.cooking.history[controller.cooking.current_index] != current_step:
		return
	
	controller.cooking._on_next_button_pressed()
