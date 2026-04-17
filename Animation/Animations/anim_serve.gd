extends RefCounted
class_name AnimServe

static func play(controller: AnimationController, ingredients: Array[Ingredient], container : ContainerTool) -> void:
	print("serve animation called")
	controller.setup_context(Global.actions.SERVE, container)

	var from_pos : Vector2 = controller.get_container_target_position(container)
	var to_pos := controller.counter_center_point.global_position

	var node := Node2D.new()
	node.position = from_pos
	controller.fx_layer.add_child(node)

	var tween := controller.create_tween()
	tween.tween_property(node, "global_position", to_pos, 0.5) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_IN_OUT)

	await tween.finished
	node.queue_free()
