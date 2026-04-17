class_name Step


var id: int
var state: Global.states
var description: String
var dependency: Array[Step]
var priority: int
var actions: Array


func _init(
	_id: int,
	_description: String,
	_dependency: Array[Step],
	_priority: int,
	_actions: Array,
	_state: Global.states = Global.states.NOT_READY
):
	id = _id
	description = _description
	state = _state
	dependency = _dependency
	priority = _priority
	actions = _actions
	
	
func activate():
	for action in actions:
		match action.type:
			Global.actions.ADD:
				var old_ingredients = action.container.ingredients.duplicate()
				add.execute(action.ingredients, action.opacity, action.color, action.container)
				EventBus.add_requested.emit(action.ingredients, action.container, old_ingredients)

			Global.actions.COOK:
				var old_temp = action.container.temperature
				cook.execute(action.container, action.temperature)
				EventBus.cook_requested.emit(action.container, old_temp)
				
			Global.actions.CUT:
				var original_shapes = {}
				for ingredient in action.ingredients:
					original_shapes[ingredient] = ingredient.shape
		
				cut.execute(action.ingredients, action.shape)
				EventBus.cut_requested.emit(action.ingredients, original_shapes)

			Global.actions.MIX:
				mix.execute(action.container)
				EventBus.mix_requested.emit(action.container)

			Global.actions.WAIT:
				wait.execute(action.time)
				EventBus.wait_requested.emit(action.time, self)

			Global.actions.SERVE:
				serve.execute(action.ingredients, action.container)
				EventBus.serve_requested.emit(action.ingredients, action.container)
		
	
	
