extends Control

func _on_button_pressed() -> void:
	print("A iniciar o jogo...")
	get_tree().change_scene_to_file("res://jogo.tscn")
