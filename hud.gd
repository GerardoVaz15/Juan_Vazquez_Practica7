extends CanvasLayer

signal finalizarJuego

var score = 0

func _ready() -> void:
	$Button.hide()

func add_score():
	score += 1
	$Label.text = "Monedas: " + str(score)
	
	if score == 10:
		finalizarJuego.emit()
		


func _on_finalizar_juego() -> void:
	get_tree().call_group("jugador", "desactivar_controles")
	$Button.show()


func _on_button_pressed() -> void:
	get_tree().quit()
