extends CharacterBody2D


const SPEED = 200.0
const JUMP_VELOCITY = -400.0
const velocidad_empuje = SPEED * 1
var  fuerza_empuje = 80.0 #fuerza de empuje
var contador_salto = 0 #contar los saltos
@onready var sonido_salto: AudioStreamPlayer2D = $sonido_salto
@onready var colision_manos: CollisionShape2D = $colision_manos

	
func _physics_process(delta: float) -> void:
	#gravedad
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		contador_salto = 0 #reiniciar el contador

	#saltar
	if Input.is_action_just_pressed("saltar") and contador_salto < 2:
		velocity.y = JUMP_VELOCITY
		sonido_salto.play()
		contador_salto += 1

	#derecha/izquierda
	var direction := Input.get_axis("izquierda", "derecha")
	
	#voltear personaje
	if direction > 0:
		$AnimatedSprite2D.flip_h = false
	elif  direction < 0:
		$AnimatedSprite2D.flip_h = true
	
	#activar reposo si no se mueve
	if direction != 0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	#mover la piedra
	move_and_slide()
	var empujando = false
	
	for i in get_slide_collision_count():
		var c = get_slide_collision(i)
		if c.get_collider() is RigidBody2D:
			empujando = true
			c.get_collider().apply_central_impulse(-c.get_normal() * fuerza_empuje)
	
	#animaciones
	#animacion salto y doble salto
	if not is_on_floor():
		if contador_salto == 1:
			$AnimatedSprite2D.play("salto")
		elif contador_salto == 2 :
			$AnimatedSprite2D.play("doble_salto")
		
	#animacion emujar
	elif empujando and direction != 0:
		$AnimatedSprite2D.play("empujar")
		velocity.x = direction * velocidad_empuje
		colision_manos.disabled = false
		
	#animacion caminar
	elif direction != 0:
		$AnimatedSprite2D.play("caminar")
		
	#animacion reposo
	else:
		$AnimatedSprite2D.play("reposo")
