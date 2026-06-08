@abstract extends Panel
class_name QUESTION

@export var QUES_TXT_Title: String = "Wow, So temper!"
@export var QUES_TXT_Question: String = "I dont now..."
var Seperator_instance = VBoxContainer

func _ready() -> void:
	
	set_anchors_preset(Control.PRESET_FULL_RECT,true)
	insert_Main_Seperator(self)
	Seperator_instance = get_child(0)
	insert_Title(Seperator_instance)
	insert_Question(Seperator_instance)
	_Setup()

func insert_Main_Seperator(Parent: Node):
	var Seperator: VBoxContainer = VBoxContainer.new()
	Seperator.name = "Seperator"
	Seperator.set_anchors_preset(Control.PRESET_FULL_RECT,true)
	Parent.add_child(Seperator)

func insert_Title(Parent: Node):
	var Title: Label = Label.new()
	Title.text = QUES_TXT_Title
	Title.name = "Title"
	Title.label_settings = preload("res://Label/Title_Label.tres")
	Title.set_anchors_preset(Control.PRESET_TOP_WIDE,true)
	Title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	Parent.add_child(Title)

func insert_Question(Parent: Node):
	var Question: Label = Label.new()
	Question.text = QUES_TXT_Question
	Question.name = "Question"
	Question.label_settings = preload("res://Label/Question_Label.tres")
	Question.set_anchors_preset(Control.PRESET_FULL_RECT,true)
	Question.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	Parent.add_child(Question)

@abstract func _Setup()
@abstract func fade(scroll: float)
var scroll: float = 0

func _process(delta: float) -> void:
	Seperator_instance.get_child(0).visible_ratio = scroll
	Seperator_instance.get_child(1).visible_ratio = scroll
	scroll += delta
	fade(scroll)
