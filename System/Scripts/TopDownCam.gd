extends Camera2D

@export var MaxZoom = 5;
@export var MinZoom = 1;
@export var ZoomStep = .5
var current_zoom = 3.0


func _input(event: InputEvent) -> void:
	if event.is_action_released("ScrollUp"):
		changeZoom(+ZoomStep)
	elif  event.is_action_released("ScrollDown"):
		changeZoom(-ZoomStep)
		


func changeZoom(amount: float):
	if current_zoom == MaxZoom and amount > 0:
		return
	if current_zoom == MinZoom and amount < 0:
		return
	current_zoom += amount
	current_zoom = clampf(current_zoom,MinZoom,MaxZoom)
	print(current_zoom)
	zoom.x = current_zoom
	zoom.y = current_zoom
