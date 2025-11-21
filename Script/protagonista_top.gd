extends CharacterBody2D


const SPEED = 200.0
const JUMP_VELOCITY = -400.0
@onready var animacion: AnimatedSprite2D = $AnimatedSprite2D2

func _physics_process(_delta):
	var direction = Vector2.ZERO
	
	direction.x = Input.get_axis("izquierda", "derecha")
	direction.y = Input.get_axis("arriba", "abajo")
	
	velocity = direction.normalized() * SPEED
	move_and_slide()
	
	#animaciones
	if direction != Vector2.ZERO:
		#horizonal
		if abs(direction.x) > abs(direction.y):
			animacion.play("caminar")
			if direction.x > 0:
				animacion.flip_h = false
			else:
				animacion.flip_h = true
		#vertical
		else:
			if direction.y > 0:
				animacion.play("abajo")
			else:
				animacion.play("arriba")
				
	else:
		animacion.play("reposo")
		
