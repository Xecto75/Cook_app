extends Control

var recipe: Recipe

@onready var ingredients = $Scroll/Vbox/Margin/Ingredients
@onready var recipe_name = $Scroll/Vbox/Thumbnail/VBox/Margin/recipeTitle
@onready var recipe_image = $Scroll/Vbox/Thumbnail/recipeImage

func setup(_recipe: Recipe):
	var font = load("res://Assets/UI/fonts/Roboto-VariableFont_wdth,wght.ttf")
	
	recipe = _recipe
	
	recipe_image.texture = recipe.image
	recipe_name.text = recipe.name
	
	for ingredient in recipe.ingredients:
		var hbox = HBoxContainer.new()
		
		var ing_name = Label.new()
		var ing_qte = Label.new()
		var ing_img = TextureRect.new()
		var spacer = Control.new()

		spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		
		ing_img.texture = ingredient.image
		ing_img.custom_minimum_size = Vector2(64, 64)
		ing_img.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		ing_img.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		
		ing_name.text = ingredient.name
		ing_name.add_theme_color_override("font_color", Color("#111111"))
		ing_name.add_theme_font_size_override("font_size", 40)
		ing_name.add_theme_font_override("font", font)
		
		# ✅ FORMAT QUANTITY + UNIT
		var unit_str := ""
		match ingredient.unit:
			Global.units.UNIT: unit_str = ""
			Global.units.GRAM: unit_str = " g"
			Global.units.ML: unit_str = " mL"
			Global.units.TEA: unit_str = " tsp"
			Global.units.TABLE: unit_str = " tbsp"
			Global.units.CUP: unit_str = " cup"
		
		ing_qte.text = str(ingredient.quantity) + unit_str
		ing_qte.add_theme_color_override("font_color", Color("#111111"))
		ing_qte.add_theme_font_size_override("font_size", 40)
		ing_qte.add_theme_font_override("font", font)

		hbox.add_child(ing_img)
		hbox.add_child(ing_name)
		hbox.add_child(spacer)
		hbox.add_child(ing_qte)

		ingredients.add_child(hbox)
		
func _on_start_button_pressed() -> void:
	var scene = preload("res://UIScenes/Cooking.tscn").instantiate()
	scene.recipe = recipe
	get_tree().root.add_child(scene)
	
	get_tree().current_scene.queue_free()
	get_tree().current_scene = scene



func _on_back_pressed() -> void:
	print("clicked back button")
	get_tree().change_scene_to_file("res://UIScenes/Home.tscn")
