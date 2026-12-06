extends CollisionObject3D
class_name Interactable


@export var prompt_message: String = "Empty"


func interact(object: Node) -> void:
	object.visible = !object.visible
