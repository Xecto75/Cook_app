extends Control
class_name Thumbnail

@onready var label = $Button/Margin/Label
@onready var bg = $Button/ColorRect

var recipe: Recipe


func setup(title: String, _recipe: Recipe):
	await ready
	label.text = title
	recipe = _recipe


func _ready():
	# visuel simple
	bg.color = Color("#546676")




func _on_button_pressed() -> void:
	var scene = load("res://UIScenes/Recipe.tscn").instantiate()
	get_tree().root.add_child(scene)
	scene.setup(recipe)
	scene.recipe = recipe
	
	get_tree().current_scene.queue_free()
	get_tree().current_scene = scene
