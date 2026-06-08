extends QUESTION
class_name Q_BOOL

var Seperator_instance_sub: HBoxContainer
var A1T: String
var A2T: String

var valid_answer: bool
var button_1: Button
var button_2: Button

func _Setup():
	insert_Seperator(Seperator_instance)
	Seperator_instance_sub = get_node("Seperator/Seperator")
	insert_Gravity(Seperator_instance_sub)
	insert_Gravity(Seperator_instance_sub)
	insert_Button(Seperator_instance_sub.get_child(0), A1T)
	insert_Button(Seperator_instance_sub.get_child(1), A2T)
	button_1 = Seperator_instance_sub.get_child(0).get_child(0)
	button_2 = Seperator_instance_sub.get_child(1).get_child(0)
	
	button_1.pressed.connect(evaluate.bind(true))
	button_2.pressed.connect(evaluate.bind(false))


func evaluate(value: bool):
	if value == valid_answer: print(true)
	else: print(false)

func insert_Seperator(Parent: Node):
	var Seperator: HBoxContainer = HBoxContainer.new()
	Seperator.name = "Seperator"
	Seperator.set_anchors_preset(Control.PRESET_FULL_RECT,true)
	Seperator.alignment = BoxContainer.ALIGNMENT_CENTER
	Parent.add_child(Seperator)

func insert_Gravity(Parent: Node):
	var Gravity: CenterContainer = CenterContainer.new()
	Gravity.name = "Gravity"
	Gravity.set_anchors_preset(Control.PRESET_FULL_RECT,true)
	Parent.add_child(Gravity)

func insert_Button(Parent: Node, Text: String):
	var Pressy: Button = Button.new()
	Pressy.name = "Pressy"
	Pressy.set_anchors_preset(Control.PRESET_FULL_RECT,true)
	Pressy.custom_minimum_size = Vector2(250,100)
	Pressy.text = Text
	Parent.add_child(Pressy)

func fade(scroll: float):
	Seperator_instance_sub.modulate = Color(1.0, 1.0, 1.0, scroll - 0.5)
