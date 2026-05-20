extends Control
class_name Thumbnail

@onready var label = $Button/Margin/Label
@onready var bg_image = $Button/TextureRect
@onready var button = $Button

var recipe: Recipe

func setup(title: String, _recipe: Recipe):
	await ready
	label.text = title
	recipe = _recipe

	if recipe != null and recipe.image != null:
		await _apply_cropped_texture(recipe.image)
		bg_image.visible = true
	else:
		bg_image.visible = false


func _ready():
	bg_image.visible = false


func _apply_cropped_texture(original_texture: Texture2D):
	# attendre que button.size soit correct
	await get_tree().process_frame
	await get_tree().process_frame

	var target_w = int(button.size.x)
	var target_h = int(button.size.y)

	if target_w <= 0 or target_h <= 0:
		return

	var img = original_texture.get_image()
	img.decompress()

	var img_w = img.get_width()
	var img_h = img.get_height()

	var target_ratio = float(target_w) / target_h
	var img_ratio = float(img_w) / img_h

	var crop_w: int
	var crop_h: int

	if img_ratio > target_ratio:
		# crop horizontal
		crop_h = img_h
		crop_w = int(img_h * target_ratio)
	else:
		# crop vertical
		crop_w = img_w
		crop_h = int(img_w / target_ratio)

	var x = int((img_w - crop_w) / 2)
	var y = int((img_h - crop_h) / 2)

	var cropped = img.get_region(Rect2i(x, y, crop_w, crop_h))
	cropped.resize(target_w, target_h, Image.INTERPOLATE_LANCZOS)

	bg_image.texture = ImageTexture.create_from_image(cropped)


func _on_button_pressed() -> void:
	var scene = load("res://UIScenes/Recipe.tscn").instantiate()
	get_tree().root.add_child(scene)
	scene.setup(recipe)
	scene.recipe = recipe
	
	get_tree().current_scene.queue_free()
	get_tree().current_scene = scene
