## 计算器类 - 处理计算逻辑和状态
class_name Calculator extends RefCounted

## 当前显示数字变化时发出
signal current_number_changed
## 计算结果变化时发出
signal result_changed

## 当前显示的数字文本
var display_text: String = "0"
## 计算过程和结果文本
var result_text: String = ""

## 第一个操作数
var _first_operand: float = 0.0
## 第二个操作数
var _second_operand: float = 0.0
## 第一个操作数的显示文本
var _display_first: String = ""
## 第二个操作数的显示文本
var _display_second: String = ""
## 当前运算符
var _operator: String = ""
## 是否等待新输入
var _waiting_for_input: bool = true
## 是否已有第二个操作数
var _has_second_operand: bool = false


## 输入数字，追加到当前显示
func input_number(value: int):
	if _waiting_for_input:
		display_text = str(value)
		_waiting_for_input = false
	else:
		if display_text == "0":
			display_text = str(value)
		else:
			display_text += str(value)
	current_number_changed.emit()


## 加法
func add():
	_set_operator("+")


## 减法
func sub():
	_set_operator("-")


## 乘法
func mul():
	_set_operator("×")


## 除法
func div():
	_set_operator("/")


## 设置运算符，处理连续运算
func _set_operator(op: String):
	if _operator and not _waiting_for_input:
		_perform_calculation()
	else:
		_first_operand = float(display_text)
		_display_first = display_text
	
	_operator = op
	_waiting_for_input = true
	_has_second_operand = false
	_display_second = ""
	_update_result_text()
	result_changed.emit()


## 计算结果，支持连续等于
func equal():
	if not _operator:
		return
	
	if _has_second_operand:
		_display_first = display_text
	else:
		_second_operand = float(display_text)
		_display_second = display_text
		_has_second_operand = true
	
	_first_operand = _calculate(_first_operand, _second_operand, _operator)
	display_text = _format_number(_first_operand)
	_waiting_for_input = true
	_update_result_text()
	current_number_changed.emit()
	result_changed.emit()


# 执行计算并更新显示
func _perform_calculation():
	var second = float(display_text)
	_second_operand = second
	_display_second = display_text
	_has_second_operand = true
	_first_operand = _calculate(_first_operand, second, _operator)
	display_text = _format_number(_first_operand)
	_display_first = display_text
	_waiting_for_input = true


# 核心计算函数，返回运算结果
func _calculate(a: float, b: float, op: String) -> float:
	match op:
		"+": return a + b
		"-": return a - b
		"×": return a * b
		"/":
			if b == 0:
				return NAN
			return a / b
	return 0.0


# 更新结果文本显示
func _update_result_text():
	if _operator:
		result_text = _display_first + _operator
		if _has_second_operand:
			result_text += _display_second + "="


# 格式化数字，整数不显示小数点
func _format_number(num: float) -> String:
	if is_nan(num):
		return "Error"
	if num == int(num):
		return str(int(num))
	return str(num)


# 输入两个0
func input_00():
	if _waiting_for_input:
		display_text = "0"
		_waiting_for_input = false
	else:
		if display_text != "0":
			display_text += "00"
	current_number_changed.emit()


# 输入小数点
func input_dot():
	if _waiting_for_input:
		display_text = "0."
		_waiting_for_input = false
	else:
		if "." not in display_text:
			display_text += "."
	current_number_changed.emit()


# 清除当前输入
func clear_entry():
	display_text = "0"
	_waiting_for_input = true
	_has_second_operand = false
	_display_second = ""
	_update_result_text()
	current_number_changed.emit()
	result_changed.emit()


# 清除所有内容
func clear_all():
	display_text = "0"
	result_text = ""
	_first_operand = 0.0
	_second_operand = 0.0
	_display_first = ""
	_display_second = ""
	_operator = ""
	_waiting_for_input = true
	_has_second_operand = false
	current_number_changed.emit()
	result_changed.emit()


# 退格，删除最右侧的数字
func backspace():
	if _waiting_for_input:
		return
	if display_text.length() > 1:
		display_text = display_text.substr(0, display_text.length() - 1)
		if display_text == "-" or display_text == "-0":
			display_text = "0"
			_waiting_for_input = true
		elif display_text == "0":
			_waiting_for_input = true
	else:
		display_text = "0"
		_waiting_for_input = true
	current_number_changed.emit()
