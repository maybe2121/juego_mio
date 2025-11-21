extends Area2D

@onready var tiempo: Timer = $tiempo
@onready var sonido_daño: AudioStreamPlayer2D = $sonido_daño


func _on_body_entered(_body: Node2D) -> void:
	print("Haz perdido!!!!") 
	sonido_daño.play()
	tiempo.start()


func _on_tiempo_timeout() -> void:
	get_tree().reload_current_scene()
