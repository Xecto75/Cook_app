extends Resource
class_name add

static func execute(ingredients: Array[Ingredient], opacity: float, container: ContainerTool):

	if container == null:
		return

	var all_ingredients: Array[Ingredient] = []

	# récupérer ancien contenu
	for item in container.ingredients:
		if item is MIX:
			all_ingredients.append_array(item.ingredients)
		else:
			all_ingredients.append(item)

	# ajouter nouveaux ingrédients
	all_ingredients.append_array(ingredients)

	# -------------------------
	# 🔥 CALCUL COULEUR AUTO
	# -------------------------
	var final_color := Color(0,0,0)
	var count := 0

	for ing in all_ingredients:
		var c = ing.get_average_color()
		final_color += c
		count += 1

	if count > 0:
		final_color /= count
	else:
		final_color = Color.WHITE

	# -------------------------
	# MIX
	# -------------------------
	var mix = MIX.new(
		container.type,
		all_ingredients,
		opacity,
		final_color
	)

	container.ingredients.clear()
	container.ingredients.append(mix)
