extends RefCounted
class_name AnimCut

static func play(controller: AnimationController, ingredients: Array[Ingredient], original_shapes: Dictionary) -> void:
	print("cut animation called")
	controller.setup_context(Global.actions.CUT)

	if ingredients.is_empty():
		return

	var ingredient = ingredients[0]

	var center = controller.CutingBoardPoint.global_position
	var screen_pos = controller.fx_layer.get_global_transform().affine_inverse() * center

	var real_shape = ingredient.shape
	var old_shape = original_shapes[ingredient]

	var first_time = not ingredient.has_meta("cut_done")

	if first_time:
		ingredient.set_meta("cut_done", true)

		# -------------------
		# OG
		# -------------------
		ingredient.shape = old_shape
		var ingredient_node = controller.spawn_ingredient_visual(ingredient, screen_pos)
		ingredient.shape = real_shape
		ingredient_node.z_index = 10

		# -------------------
		# KNIFE
		# -------------------
		var knife := Sprite2D.new()
		var path := "res://Assets/Tools/knife.png"

		if ResourceLoader.exists(path):
			knife.texture = load(path)

		knife.centered = true
		knife.scale = Vector2(0.9, 0.9)
		knife.z_index = 11
		knife.offset = Vector2(0, -knife.texture.get_height() / 2)
		knife.position = screen_pos + Vector2(200, 30)
		knife.rotation = deg_to_rad(-25)

		controller.fx_layer.add_child(knife)

		var tween := controller.create_tween()

		# 🔪 coups (~2s)
		for i in range(6):
			tween.tween_property(knife, "rotation", deg_to_rad(-70), 0.15)
			tween.tween_property(knife, "rotation", deg_to_rad(-25), 0.15)

		# 🔥 switch → morceaux
		tween.tween_callback(func():
			if is_instance_valid(ingredient_node):
				ingredient_node.queue_free()
			controller.spawn_cut_pieces(ingredient, real_shape, screen_pos)
		)

		# pause
		tween.tween_interval(2.0)

		# 🔥 RESET → loop visuel
		tween.tween_callback(func():
			controller.clear_visuals()

			ingredient.shape = old_shape
			var ing_node = controller.spawn_ingredient_visual(ingredient, screen_pos)
			ingredient.shape = real_shape
			ing_node.z_index = 10

			var knife2 := Sprite2D.new()
			if ResourceLoader.exists(path):
				knife2.texture = load(path)

			knife2.centered = true
			knife2.scale = Vector2(0.9, 0.9)
			knife2.z_index = 11
			knife2.offset = Vector2(0, -knife2.texture.get_height() / 2)
			knife2.position = screen_pos + Vector2(200, 30)
			knife2.rotation = deg_to_rad(-25)

			controller.fx_layer.add_child(knife2)
			controller.current_loop_node = knife2

			var loop_tween := controller.create_tween()
			controller.current_loop_tween = loop_tween
			loop_tween.set_loops()

			loop_tween.tween_property(knife2, "rotation", deg_to_rad(-70), 0.15)
			loop_tween.tween_property(knife2, "rotation", deg_to_rad(-25), 0.15)
		)

		return

	# -------------------
	# LOOP DIRECT (retour step)
	# -------------------
	controller.clear_visuals()

	ingredient.shape = old_shape
	var ing_node = controller.spawn_ingredient_visual(ingredient, screen_pos)
	ingredient.shape = real_shape
	ing_node.z_index = 10

	var knife := Sprite2D.new()
	var path := "res://Assets/Tools/knife.png"

	if ResourceLoader.exists(path):
		knife.texture = load(path)

	knife.centered = true
	knife.scale = Vector2(0.9, 0.9)
	knife.z_index = 11
	knife.offset = Vector2(0, -knife.texture.get_height() / 2)
	knife.position = screen_pos + Vector2(200, 30)
	knife.rotation = deg_to_rad(-25)

	controller.fx_layer.add_child(knife)
	controller.current_loop_node = knife

	var tween := controller.create_tween()
	controller.current_loop_tween = tween
	tween.set_loops()

	tween.tween_property(knife, "rotation", deg_to_rad(-70), 0.15)
	tween.tween_property(knife, "rotation", deg_to_rad(-25), 0.15)
