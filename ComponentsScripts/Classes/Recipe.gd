class_name Recipe

var name: String
var description: String
var image: CompressedTexture2D
var ingredients: Array[Ingredient]

var steps: Array[Step]
var current_step: Step
var last_completed_step: Step

func _init(_name: String, _description: String, _image: CompressedTexture2D, _ingredients: Array[Ingredient], _steps: Array[Step]):
	name = _name
	description = _description
	image = _image
	
	ingredients = _ingredients
	steps = _steps
	
func run_step(step: Step):
	current_step = step
	current_step.state = Global.states.IN_PROGRESS

	step.activate()
