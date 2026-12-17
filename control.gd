extends Control
@onready var CloneButton = $CreateButton
@onready var Bar = $ScrollContainer/VBoxContainer/TextureRect
@onready var VBox = $ScrollContainer/VBoxContainer
@onready var CloneTable = [Bar]
@onready var NoteData = {
	Bar : "Please write" }

var waitbro = true


func _ready() -> void:
	CloneButton.pressed.connect(_Clone)
	print(OS.get_data_dir())
	
func _Clone():
	var BarCopy = Bar.duplicate()
	var aNumber = BarCopy.get_child(0)
	BarCopy.name = str(CloneTable.size())
	CloneTable.insert(CloneTable.size(), BarCopy)
	NoteData[BarCopy] = "Please write"
	print(NoteData)
	aNumber.text = str(CloneTable.size())
	VBox.add_child(BarCopy)
	_Delete(BarCopy)
		
func _Delete(BarCopy):
	var DeleteButton = BarCopy.get_child(1)
	DeleteButton.visible = true
	print(DeleteButton)
	DeleteButton.pressed.connect(_Check.bind(BarCopy))

func _Check(BarCopy):
	BarCopy.queue_free()
	CloneTable.erase(BarCopy)
	NoteData.erase(BarCopy)
	


	
