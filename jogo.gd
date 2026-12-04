extends Node2D

var pontos_jogador: int = 0
var pontos_cpu: int = 0
const META_PONTOS: int = 5

@onready var placar_jogador_label: Label = $HUD/PlacarJogador
@onready var placar_cpu_label: Label = $HUD/PlacarCPU
@onready var bola: CharacterBody2D = $Bola

func _process(delta: float) -> void:
	if bola:
		if bola.global_position.x < 0:
			pontos_cpu += 1
			atualizar_placar()
			verificar_vencedor()
			bola.resetar_bola()
			
		elif bola.global_position.x > 1152:
			pontos_jogador += 1
			atualizar_placar()
			verificar_vencedor()
			bola.resetar_bola()

func atualizar_placar() -> void:
	placar_jogador_label.text = str(pontos_jogador)
	placar_cpu_label.text = str(pontos_cpu)
	
	if pontos_jogador >= 3 or pontos_cpu >= 3:
		if bola:
			bola.velocidade = 450.0
			print("Velocidade aumentada!")

func verificar_vencedor() -> void:
	if pontos_jogador >= META_PONTOS:
		print("O Jogador venceu!")
	elif pontos_cpu >= META_PONTOS:
		print("A CPU venceu!")
