extends Button
class_name TimerItem

@onready var current_time = $VBox/Time
@onready var container_name = $VBox/grossebite
@onready var bar = $VBox/Control/Timer

var container = null

func update_time(time_left: float, max_time: float):
	if not is_instance_valid(self):
		return
		
	if bar:
		bar.max_value = max_time
		bar.value = time_left

	if current_time:
		current_time.text = str(int(time_left))

func _ready():
	if container != null:
		container_name.text = container.name

func setup(_container):
	container = _container
