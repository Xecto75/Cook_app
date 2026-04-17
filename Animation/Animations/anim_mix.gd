extends RefCounted
class_name AnimMix

static func play(controller: AnimationController, container : ContainerTool) -> void:
	print("mix animation called")
	controller.setup_context(Global.actions.MIX, container)
	
	var empty_container : bool = container.ingredients.is_empty()
	var is_stove = controller.stove_bg.visible

	var target : Vector2
	if is_stove:
		target = controller.stove_pan_point.position
	else:
		target = controller.counter_center_point.position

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
	container_node.flip_v = true
	container_node.position = target - offset

	controller.fx_layer.add_child(container_node)
	controller.current_loop_node = container_node

	# -------------------
	# PIVOT (rotation)
	# -------------------
	var pivot := Node2D.new()
	pivot.position = target
	controller.fx_layer.add_child(pivot)

	# -------------------
	# CONTENU
	# -------------------
	for item in container.ingredients:

		# 🔥 cas MIX
		if item is MIX:
			var node = controller.spawn_mix_visual(item, container, target)

			node.get_parent().remove_child(node)
			pivot.add_child(node)

			node.position = Vector2.ZERO

		# 🔥 cas INGREDIENT
		else:
			var node = controller.spawn_ingredient_visual(item, target)
			node.z_index = 11

			node.get_parent().remove_child(node)
			pivot.add_child(node)

			node.position = Vector2.ZERO
			node.scale = Vector2(0.4, 0.4)

	# -------------------
	# ROTATION
	# -------------------
	var tween := controller.create_tween()
	controller.current_loop_tween = tween
	tween.set_loops()

	tween.tween_property(pivot, "rotation_degrees", 360.0, 1.2).as_relative()
