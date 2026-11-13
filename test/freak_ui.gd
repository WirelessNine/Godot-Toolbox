extends Control

const TWEEN_PRESET: TweenPreset = preload("uid://bwhwafmbjoxqd")
const RELATIVE_PRESET = preload("uid://3w441etipppa")
const FADE: TweenPreset = preload("uid://cjs4aqgw4e41h")

@onready var bg: ColorRect = $BG

@onready var menu: Menu = $Menu
@onready var menu_2: Menu = $Menu2
@onready var hud: Menu = $HUD
@onready var fade: ColorRect = $Fade


func _ready() -> void:
	MenuManager.set_hud(hud)
	MenuManager.set_background(bg)
	MenuManager.set_transition(fade, FADE)

	await get_tree().create_timer(1.0).timeout

	MenuManager.play_transition(true)

	await MenuManager.transition_finished

	MenuManager.play_transition(false)


func _on_play_pressed() -> void:
	menu.toggle()


func _on_play_2_pressed() -> void:
	menu_2.toggle()
