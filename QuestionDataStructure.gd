class_name QuestionDataStructure extends Node
var questions: Array = []
var units: Array[Array] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#adds a question to the array
func addQuestion(question: Question,unit: Array = []) ->void:
	unit.append(question)
	questions.append(question)

#gets a random question unless one is specified	
func getQuestion(unit: int=-1,i: int=-1) -> Question:
	if unit ==-1:
		return questions.pick_random() if i==-1 else units.pick_random()[i]
	return units[unit].pick_random() if i==-1 else units[unit][i]

#removes a question from the array
func removeQuestion(question: Question)-> Question:
	for i in questions:
		if questions[i]==question:
			questions.remove_at(i)
			return question
	return null

func loadQuestions(file_path):
	if !FileAccess.file_exists(file_path):
		print("File does not exist: ", file_path)
		return
	var file = FileAccess.open(file_path, FileAccess.READ);
	if file:
		var nextQ:Question
		var unitIndex = -1
		var text = file.get_as_text().rsplit("\n",true)
		#handles each line
		for i in text.size():
			#handle comment lines
			var firstChar = text.get(i).left(1)
			if firstChar=='#':
				continue
			#handle unit devitions
			if firstChar=='%':
				units.append([])
				unitIndex+=1
				continue
			#handles each question
			nextQ = Question.new()
			nextQ.setQuestion(text[i])
			# addQuestion(nextQ,units[unitIndex] if unitIndex!= -1 else null)
			# GETS ERROR: Invalid type in function 'addQuestion' in base 'Node (QuestionDataStructure)'. Cannot convert argument 2 from Nil to Array.
			addQuestion(nextQ,units)
		file.close()
