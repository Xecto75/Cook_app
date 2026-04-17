extends Node
class_name AnimationController

const AnimAdd    = preload("res://Animation/Animations/anim_add.gd")
const AnimCut    = preload("res://Animation/Animations/anim_cut.gd")
const AnimMix    = preload("res://Animation/Animations/anim_mix.gd")
const AnimCook   = preload("res://Animation/Animations/anim_cook.gd")
const AnimWait   = preload("res://Animation/Animations/anim_wait.gd")
const AnimServe  = preload("res://Animation/Animations/anim_serve.gd")

@export var ingredient_layer: Control
@export var container_layer: Control
@export var fx_layer: Control

@export var prep_spawn_point: Marker2D
@export var stove_pan_point: Marker2D
@export var counter_center_point: Marker2D
@export var CutingBoardPoint: Marker2D

@export var stove_bg: TextureRect
@export var counter_bg: TextureRect
@export var cutting_board_bg: TextureRect
@export var oven_bg: TextureRect

@onready var tempInd = $Control
@onready var tempThumb = $Control/TempThumb
@onready var timeControl = $Time
@onready var timer = $Time/Timer
var animations_enabled := true

var cooking : Control

var current_loop_tween: Tween = null
var current_loop_node: Node = null


func _ready() -> void:
	EventBus.add_requested.connect(_on_add_requested)
	EventBus.cut_requested.connect(_on_cut_requested)
	EventBus.mix_requested.connect(_on_mix_requested)
	EventBus.cook_requested.connect(_on_cook_requested)
	EventBus.wait_requested.connect(_on_wait_requested)



func _on_add_requested(ingredients, container, old_ingredients) -> void:
	if not animations_enabled:
		return

	stop_current_loop()
	await AnimAdd.play(self, ingredients, container, old_ingredients)


func _on_cut_requested(ingredients, original_shapes) -> void:
	if not animations_enabled:
		return
		
	stop_current_loop()
	await AnimCut.play(self, ingredients, original_shapes)


func _on_mix_requested(container) -> void:
	if not animations_enabled:
		return

	stop_current_loop()
	await AnimMix.play(self, container)


func _on_cook_requested(container, temperature) -> void:
	if not animations_enabled:
		return

	stop_current_loop()
	await AnimCook.play(self, container, temperature)


func _on_wait_requested(time, current_step) -> void:
	if not animations_enabled:
		return

	stop_current_loop()
	await AnimWait.play(self, time, current_step)

func _on_serve_requested(ingredients, container) -> void:
	if not animations_enabled:
		return

	stop_current_loop()
	await AnimServe.play(self, ingredients, container)



func stop_current_loop() -> void:
	if current_loop_tween:
		current_loop_tween.kill()
		current_loop_tween = null

	if is_instance_valid(current_loop_node):
		current_loop_node.queue_free()
		current_loop_node = null


func setup_context(action_type, container = null) -> void:
	match action_type:

		Global.actions.CUT:
			show_cutting_board()

		Global.actions.ADD, Global.actions.MIX:
			if is_pan(container):
				show_stove()
			if is_pot(container):
				if container.ingredients.is_empty():
					show_counter()
				else:
					show_stove()
			elif is_bowl(container):
				show_counter()

		Global.actions.COOK:
			if is_pan(container):
				show_stove()
			elif is_pot(container):
				show_stove()
			elif is_oven(container):
				show_oven()

		Global.actions.WAIT:
			show_counter()

		_:
			show_counter()
			
			
func is_pan(container) -> bool:
	return container.name.to_lower() == "pan"
	
func is_pot(container) -> bool:
	return container.name.to_lower() == "pot"

func is_bowl(container) -> bool:
	return container.name.to_lower() == "bowl"

func is_oven(container) -> bool:
	return container.name.to_lower() == "oven"
	
	
func hide_all_backgrounds():
	stove_bg.visible = false
	counter_bg.visible = false
	cutting_board_bg.visible = false
	oven_bg.visible = false
	
	
func show_stove():
	hide_all_backgrounds()
	stove_bg.visible = true

func show_counter():
	hide_all_backgrounds()
	counter_bg.visible = true

func show_cutting_board():
	hide_all_backgrounds()
	cutting_board_bg.visible = true

func show_oven():
	hide_all_backgrounds()
	oven_bg.visible = true
	
func clear_visuals():
	for c in fx_layer.get_children():
		c.queue_free()
	for c in ingredient_layer.get_children():
		c.queue_free()

	current_loop_node = null

	if current_loop_tween:
		current_loop_tween.kill()
		current_loop_tween = null
		
func spawn_ingredient_visual(ingredient: Ingredient, start_pos: Vector2) -> Node2D:
	var root := Node2D.new()
	root.position = start_pos
	root.z_index = 11

	# -------------------
	# ORIGINAL
	# -------------------
	if ingredient.shape == Global.shapes.ORIGINAL:
		var node := Sprite2D.new()

		if ingredient.image != null:
			node.texture = ingredient.image
		else:
			push_error("Ingredient has no image: " + ingredient.name)

		node.centered = true
		node.scale = Vector2(0.5, 0.5)

		root.add_child(node)
		ingredient_layer.add_child(root)
		return root

	# -------------------
	# SHAPES → utilise ta fonction
	# -------------------
	root = spawn_cut_pieces(ingredient, ingredient.shape, start_pos)

	# ⚠️ on retourne quand même un node vide pour compatibilité
	return root
	
func spawn_container_content(container, position: Vector2):
	for item in container.ingredients:
		if item is MIX:
			var node = spawn_mix_visual(item, container, position)
			node.z_index = 12
		else:
			var node = spawn_ingredient_visual(item, position)
			node.z_index = 12
			node.scale = Vector2(0.4, 0.4)

func spawn_mix_visual(mix: MIX, container, position: Vector2) -> Polygon2D:
	var node := Polygon2D.new()

	# 🔥 taille selon container
	var radius : float

	match container.name.to_lower():
		"pan":
			radius = 105
		"pot":
			radius = 115
		"bowl":
			radius = 110
		_:
			radius = 150

	# 🔥 créer cercle
	var points = []
	var segments = 24

	for i in range(segments):
		var angle = TAU * i / segments
		points.append(Vector2(cos(angle), sin(angle)) * radius)

	node.polygon = points

	# 🔥 couleur + opacité
	node.color = mix.color
	node.modulate.a = mix.opacity

	node.position = position
	node.z_index = 11

	ingredient_layer.add_child(node)
	return node
	
func get_tool_center_offset(container_name: String) -> Vector2:
	match container_name.to_lower():
		"pan":
			return Vector2(0, -94)
		"pot":
			return Vector2(0, -92)
		"bowl":
			return Vector2.ZERO
		"plate":
			return Vector2.ZERO
		_:
			return Vector2.ZERO
			

func spawn_cut_pieces(ingredient: Ingredient, shape: int, center: Vector2) -> Node2D:
	var root := Node2D.new()
	root.position = center
	root.z_index = 12

	var texture_path = ""
	
	#Parameters
	var piece_count : int
	var min_radius: float
	var max_radius : float
	var rotation : float

	match shape:
		Global.shapes.DICED:
			texture_path = "res://Assets/Extras/cubed.png"
			piece_count = 14
			min_radius = 5
			max_radius = 80
			rotation = 0.8
		Global.shapes.JULIENNE:
			texture_path = "res://Assets/Extras/julienne.png"
			piece_count = 16
			min_radius = 10
			max_radius = 60
			rotation = 0.4
		_:
			return root

	var angle_step = TAU / piece_count
	var tex = load(texture_path)
	var color = ingredient.get_average_color()

	

	for i in range(piece_count):
		var node = Sprite2D.new()
		node.texture = tex
		node.modulate = color

		# 🔥 angle réparti + léger random
		var base_angle = i * angle_step
		var angle = base_angle + randf_range(-0.25, 0.25)

		# 🔥 bell curve (comme tu faisais)
		var dist = (randf_range(min_radius, max_radius) + randf_range(min_radius, max_radius)) / 2.0

		var offset = Vector2(cos(angle), sin(angle)) * dist

		node.position = offset
		node.rotation = randf_range(-rotation, rotation)

		node.scale = Vector2(0.2,  0.2)
		node.centered = true

		root.add_child(node)

	ingredient_layer.add_child(root)
	return root
	
func refresh_container_visual(container) -> void:
	# très simple pour l’instant
	# ici plus tard tu affiches les ingrédients déjà dans le contenant
	pass
