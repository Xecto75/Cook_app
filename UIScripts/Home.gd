extends Control

@onready var flow = $VBox/Scroll/Margin/Flow
@onready var margin = $VBox/Scroll/Margin

func _ready():
	await get_tree().process_frame
	populate_grid(RecipeBuilder.get_fake_recipes())
	
func populate_grid(recipes):
	for c in flow.get_children():
		c.queue_free()

	var side_margin : float = margin.get_theme_constant("margin_left")
	var spacing : float = flow.get_theme_constant("h_separation")
	var min_item_width := 150.0
	var max_columns := 4.0

	var usable_width: float = flow.size.x

	var columns : int = floor((usable_width + spacing) / (min_item_width + spacing))
	columns = clamp(columns, 1.0, max_columns)

	var item_width : float = floor((usable_width - spacing * (columns - 1.0)) / columns)

	flow.add_theme_constant_override("h_separation", int(spacing))
	flow.add_theme_constant_override("v_separation", int(spacing))
	margin.add_theme_constant_override("margin_left", int(side_margin))
	margin.add_theme_constant_override("margin_right", int(side_margin))

	for recipe in recipes:
		var thumb = preload("res://ComponentsScripts/Classes/Thumbnail.tscn").instantiate()
		thumb.custom_minimum_size = Vector2(item_width, item_width * 1.25)
		thumb.setup(recipe.name, recipe)
		flow.add_child(thumb)
