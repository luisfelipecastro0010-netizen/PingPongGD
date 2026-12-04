extends CharacterBody2D

@export var velocidade: float = 350.0
var direcao: Vector2 = Vector2.ZERO

func _ready() -> void:
	resetar_bola()

func _physics_process(delta: float) -> void:
	var passos = 8
	var delta_sub = delta / float(passos)
	
	for i in range(passos):
		velocity = direcao * velocidade
		var colisao = move_and_collide(velocity * delta_sub)
		
		if colisao:
			direcao = direcao.bounce(colisao.get_normal())
			direcao = direcao.normalized()
			break

	if global_position.y <= 15:
		global_position.y = 15
		direcao.y = -direcao.y
	elif global_position.y >= 633:
		global_position.y = 633
		direcao.y = -direcao.y

func resetar_bola() -> void:
	global_position = Vector2(576, 324)
	
	var angulo_x = 1.0 if randf() > 0.5 else -1.0
	var angulo_y = randf_range(-0.4, 0.4)
	direcao = Vector2(angulo_x, angulo_y).normalized()
