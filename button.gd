extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var Parent = get_parent(). name
	print(Parent)
	pressed.connect(_clone)

func _clone():
	print("run")
	
	
