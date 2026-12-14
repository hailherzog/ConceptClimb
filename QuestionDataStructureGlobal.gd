extends Node
static var questions: Array = []
static var units: Array[Array] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#adds a question to the array
static func addQuestion(question: Question,unit: Array = []) ->void:
	unit.append(question)
	questions.append(question)

#gets a random question unless one is specified	
static func getQuestion(unit: int=-1,i: int=-1) -> Question:
	if unit >=units.size():
		print("unit count less than expected so random question selected")
		return questions.pick_random() if i==-1 else questions[i]
	if unit ==-1:
		return questions.pick_random() if i==-1 else questions[i]
	if i == -1:
		return units[unit].pick_random()
	if i >= units[unit].size():
		return null
	return units[unit][i]
	
#returns as many questions from the unit it can up to the limit of the specified quantity or units size 
static func getQuestions(quantity: int, unit: int =-1):
	var options = range(0,units[unit].size()) if unit != -1 else range(0,questions.size())
	var responce = []
	for i in range(0,quantity):
		if options.size() == 0:
			return responce
		var next = options.pick_random()
		var question = getQuestion(unit,next)
		if(question != null):
			responce.append(question)
			options.erase(next)
	return responce
	
#removes a question from the array
static func removeQuestion(question: Question)-> Question:
	for i in questions:
		if questions[i]==question:
			questions.remove_at(i)
			return question
	return null

static func loadQuestions(file_path):
	if !FileAccess.file_exists(file_path):
		print("File does not exist: ", file_path)
		return
	questions = []
	units = []
	var file = FileAccess.open(file_path, FileAccess.READ);
	if file:
		var nextQ:Question
		var unitIndex = -1
		var text = file.get_as_text().rsplit("\n",false)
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
			addQuestion(nextQ,units[unitIndex] if unitIndex!= -1 else [])
		file.close()
