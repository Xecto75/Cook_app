extends RefCounted
class_name AnimAdd

static func play(controller: AnimationController, ingredients: Array, container : ContainerTool, old_ingredients : Array) -> void:
	print("add animation called")
	controller.setup_context(Global.actions.ADD, container)
	
	var is_stove = controller.stove_bg.visible
	var target : Vector2
	var start : Vector2

	if is_stove:
		target = controller.stove_pan_point.position
		start = target - Vector2(0, 300)
	else:
		target = controller.counter_center_point.position
		start = target - Vector2(-400, 0)
		
	var offset = controller.get_tool_center_offset(container.name)

	# -------------------
	# CONTAINER
	# -------------------
	var container_node := Sprite2D.new()
	var name := container.name.to_lower()
	var path := "res://Assets/tools/%s.png" % name

	if ResourceLoader.exists(path):
		container_node.texture = load(path)

	container_node.centered = true
	container_node.scale = Vector2(0.4, 0.4)
	container_node.z_index = 10
	container_node.position = target - offset
	container_node.flip_v = true

	controller.fx_layer.add_child(container_node)
	controller.current_loop_node = container_node

	# -------------------
	# CONTENU AVANT
	# -------------------
	var old_nodes : Array = []

	if not old_ingredients.is_empty():
		for item in old_ingredients:
			var old_node
			if item is MIX:
				old_node = controller.spawn_mix_visual(item, container, target)
				old_node.z_index = 11
			else:
				old_node = controller.spawn_ingredient_visual(item, target)
				old_node.z_index = 11
				old_node.scale = Vector2(0.4, 0.4)
				old_node.position = target

			old_nodes.append(old_node)

	# -------------------
	# MIX FINAL
	# -------------------
	var mix_node = null
	var target_alpha := 1.0

	for item in container.ingredients:
		if item is MIX:
			mix_node = controller.spawn_mix_visual(item, container, target)
			mix_node.z_index = 11

			# 🔥 récupérer la vraie opacity
			target_alpha = item.opacity

			mix_node.modulate.a = 0.0
			break

	# -------------------
	# INGRÉDIENTS ENTRANTS
	# -------------------
	var incoming_nodes : Array = []

	for ingredient in ingredients:
		var node = controller.spawn_ingredient_visual(ingredient, start)
		incoming_nodes.append(node)

	# -------------------
	# LOOP
	# -------------------
	var tween := controller.create_tween()
	controller.current_loop_tween = tween
	tween.set_loops()

	for node in incoming_nodes:
		tween.parallel().tween_property(node, "position", target, 0.6)

	tween.tween_interval(0.1)

	for node in incoming_nodes:
		tween.parallel().tween_property(node, "modulate:a", 0.0, 0.25)

	for node in old_nodes:
		tween.parallel().tween_property(node, "modulate:a", 0.0, 0.25)

	if mix_node != null:
		tween.parallel().tween_property(mix_node, "modulate:a", target_alpha, 0.25)

	tween.tween_interval(0.5)

	tween.tween_callback(func():
		for node in incoming_nodes:
			node.position = start
			node.modulate.a = 1.0

		for node in old_nodes:
			node.modulate.a = 1.0

		if mix_node != null:
			mix_node.modulate.a = 0.0
	)
