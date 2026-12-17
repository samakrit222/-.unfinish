extends Control

func _ready() -> void:
	pass

   


func _SaveButton_Pressed() :
	$FileSave.popup()


func _LoadButton_Pressed() :
	$FileLoad.popup()

func _LoadFile(path: String) :
	print("LoadFile")
	print(path)
	var file = FileAccess.open(path, FileAccess.READ)
	$TextEdit.text = file.get_as_text()

func _SaveFile(path: String):
	print("SaveFile!")
	var file = FileAccess.open(path, FileAccess.WRITE)
	file.store_string($TextEdit.text)
