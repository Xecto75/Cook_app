extends RefCounted
class_name AnimCook

static func play(controller: AnimationController, container : ContainerTool, old_temperature : int) -> void:
	print("cook animation called")
	controller.setup_context(Global.actions.COOK, container)

	var empty_container : bool = container.ingredients.is_empty()

	controller.tempInd.visible = true

	var start_deg: int = temp_to_deg(old_temperature)
	var target_deg: int = temp_to_deg(container.temperature)
	controller.tempThumb.rotation = deg_to_rad(start_deg)

	var node := Sprite2D.new()
	var offset = controller.get_tool_center_offset(container.name)
	var name := container.name.to_lower()
	var target = controller.stove_pan_point.position
	var start = target - Vector2(0, -600)
	var container_path := "res://Assets/tools/%s.png" % name

	if ResourceLoader.exists(container_path):
		node.texture = load(container_path)

	node.centered = true
	node.scale = Vector2(0.4, 0.4)
	node.z_index = 11
	node.flip_v = true

	controller.fx_layer.add_child(node)
	controller.current_loop_node = node

	# 🍝 ingrédients si déjà présents
	if not empty_container:
		node.position = target - offset
		controller.spawn_container_content(container, target)


	var tween := controller.create_tween()
	controller.current_loop_tween = tween
	tween.set_loops()

	if empty_container:
		node.position = start - offset

		# 1️⃣ mouvement container
		tween.tween_property(node, "position", target - offset, 0.9)

		# 2️⃣ changement température (SEULE anim active)
		tween.tween_property(controller.tempThumb, "rotation", deg_to_rad(target_deg), 0.5)
		tween.tween_interval(1.0)

		# reset temp
		tween.tween_property(controller.tempThumb, "rotation", deg_to_rad(start_deg), 0.0)

		# 3️⃣ reset container (hors écran)
		tween.tween_property(node, "position", start - offset, 0.0)

	else:
		# seulement température en boucle
		tween.tween_property(controller.tempThumb, "rotation", deg_to_rad(target_deg), 0.5)
		tween.tween_interval(1.0)
		tween.tween_property(controller.tempThumb, "rotation", deg_to_rad(start_deg), 0.0)


static func temp_to_deg(temp: int):
	match temp:
		0: return 270
		1: return 245
		2: return 169
		3: return 90
		4: return 11
		5: return -65
		_: return 0
