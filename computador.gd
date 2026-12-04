extends CharacterBody2D

@export var velocidade: float = 250.0
var bola: Node2D = null

func _ready() -> void:
	await get_tree().process_frame
	if get_parent().has_node("Bola"):
		bola = get_parent().get_node("Bola")

func _physics_process(delta: float) -> void:
	if bola:
		if bola.global_position.y > global_position.y + 10:
			velocity.y = velocidade
		elif bola.global_position.y < global_position.y - 10:
			velocity.y = -velocidade
		else:
			velocity.y = 0.0
			
		move_and_slide()
