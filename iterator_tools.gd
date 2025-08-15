extends Node
func find_by_name(array : Array[Node], name : String) -> int:
	for i in range(len(array)-1):
		if array[i].name == name:
			return i
	return -1

func has_by_name(array : Array[Node], name : String) -> bool:
	for i in array:
		if i.name == name:
			return true
	return false
