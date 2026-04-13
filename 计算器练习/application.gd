extends Control

var cal = Calculator.new() as Calculator


@onready var label_current_number: Label = $PanelContainer/MarginContainer/VBoxContainer/LabelCurrentNumber
@onready var label_result: Label = $PanelContainer/MarginContainer/VBoxContainer/LabelResult


func _ready() -> void:
	cal.current_number_changed.connect(_on_current_number_changed)
	cal.result_changed.connect(_on_result_changed)


func _on_current_number_changed():
	label_current_number.text = cal.display_text


func _on_result_changed():
	label_result.text = cal.result_text


func _on_0_pressed() -> void:
	cal.input_number(0)
	


func _on_1_pressed() -> void:
	cal.input_number(1)


func _on_2_pressed() -> void:
	cal.input_number(2)


func _on_3_pressed() -> void:
	cal.input_number(3)


func _on_4_pressed() -> void:
	cal.input_number(4)


func _on_5_pressed() -> void:
	cal.input_number(5)


func _on_6_pressed() -> void:
	cal.input_number(6)


func _on_7_pressed() -> void:
	cal.input_number(7)


func _on_8_pressed() -> void:
	cal.input_number(8)


func _on_9_pressed() -> void:
	cal.input_number(9)


func _on_button_equal_pressed() -> void:
	cal.equal()


func _on_button_sub_pressed() -> void:
	cal.sub()


func _on_button_add_pressed() -> void:
	cal.add()


func _on_button_mul_pressed() -> void:
	cal.mul()


func _on_button_div_pressed() -> void:
	cal.div()


func _on_button_00_pressed() -> void:
	cal.input_00()


func _on_button_dot_pressed() -> void:
	cal.input_dot()


func _on_button_ce_pressed() -> void:
	cal.clear_entry()


func _on_button_c_pressed() -> void:
	cal.clear_all()


func _on_button_back_space_pressed() -> void:
	cal.backspace()
