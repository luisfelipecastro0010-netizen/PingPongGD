extends CharacterBody2D

@export var velocidade: float = 400.0

func _physics_process(delta: float) -> void:
	var direcao = 0.0
	
	if Input.is_action_pressed("ui_up") or Input.is_key_pressed(KEY_W):
		direcao -= 1.0
	if Input.is_action_pressed("ui_down") or Input.is_key_pressed(KEY_S):
		direcao += 1.0
		
	velocity.y = direcao * velocidade
	move_and_slide()
