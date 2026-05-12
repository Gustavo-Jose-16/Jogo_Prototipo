extends CharacterBody2D
@onready var anim = $AnimatedSprite2D
const velocidade = 100
var direcao_atual = "none"

func _ready():
	$AnimatedSprite2D.play("frente_parado")

func _physics_process(delta):
	player_movimento(delta)
	pass
	
func player_movimento(delta):
	if Input.is_action_pressed("ui_right"):
		direcao_atual = "right"
		play_anim(1)
		velocity.x = velocidade
		velocity.y = 0
	
	elif Input.is_action_pressed("ui_left"):
		direcao_atual = "left"
		play_anim(1)
		velocity.x = -velocidade
		velocity.y = 0
	
	elif Input.is_action_pressed("ui_down"):
		direcao_atual = "down"
		play_anim(1)
		velocity.y = velocidade
		velocity.x = 0
	
	elif Input.is_action_pressed("ui_up"):
		direcao_atual = "up"
		play_anim(1)
		velocity.y = -velocidade
		velocity.x = 0
	
	else:
		play_anim(0)
		velocity.y = 0
		velocity.x = 0
		
	move_and_slide()

func play_anim(movimento):
	var dir = direcao_atual
	
	
	if dir == "right":
		anim.flip_h = false
		if movimento == 1:
			anim.play("caminhada de lado")
		elif movimento == 0:
			anim.play("lado")
	if dir == "left":
		anim.flip_h = true
		if movimento == 1:
			anim.play("caminhada de lado")
		elif movimento == 0:
			anim.play("lado")
	
	if dir == "down":
		anim.flip_h = true
		if movimento == 1:
			anim.play("caminhada de frente")
		elif movimento == 0:
			anim.play("frente_parado")
	if dir == "up":
		anim.flip_h = true
		if movimento == 1:
			anim.play("caminhada de costas")
		elif movimento == 0:
			anim.play("costa_parado")
				
