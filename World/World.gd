extends Control

var Questions: Array[QUESTION]

func add_boolean(title: String, question: String,answer: bool,_a1T: String, _a2T: String):
	var boolean = Q_BOOL.new()
	boolean.QUES_TXT_Question = question
	boolean.QUES_TXT_Title = title
	boolean.A1T =_a1T
	boolean.A2T =_a2T
	Questions.append(boolean)

func _ready() -> void:
	add_boolean("Rechte","Haben wir sie?",true,"Ja","Zu viele" )
	add_child(Questions[0])
