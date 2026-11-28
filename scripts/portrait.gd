extends Control
## Retrato de busto de un linaje (humano, elfo, orco, enano) dibujado con el mismo cuerpo que el juego.

const BodyArt = preload("res://scripts/body_art.gd")
const INK := Color("1c1208")

var kind := "human"
var skin := Color("e0ac69")
var hair := "short"
var hair_c := Color("3b2314")
var beard := "none"
var beard_c := Color("3b2314")


func setup(lin: Dictionary) -> void:
	kind = String(lin.kind)
	skin = Color(String(lin.skin))
	hair = String(lin.hair)
	hair_c = Color(String(lin.hair_c))
	beard = String(lin.beard)
	beard_c = Color(String(lin.get("beard_c", lin.hair_c)))
	queue_redraw()


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	custom_minimum_size = Vector2(104, 104)
	clip_contents = true


func _poly(pts: PackedVector2Array, col: Color) -> void:
	if Geometry2D.triangulate_polygon(pts).is_empty():
		return
	draw_colored_polygon(pts, col)
	var l := pts.duplicate()
	l.append(pts[0])
	draw_polyline(l, INK, 0.02, true)


func _ell(c: Vector2, rx: float, ry: float, col: Color) -> void:
	var pts := PackedVector2Array()
	for i in 20:
		var a := TAU * i / 20.0
		pts.append(c + Vector2(cos(a) * rx, sin(a) * ry))
	draw_colored_polygon(pts, col)


func _draw() -> void:
	var s := minf(size.x, size.y) / 1.25
	var oy := size.y * 0.97
	# fondo circular
	var ctr := size * 0.5
	draw_circle(ctr, size.x * 0.48, Color("120a07"))
	draw_circle(ctr, size.x * 0.48, Color(0.83, 0.65, 0.17, 0.0))
	draw_arc(ctr, size.x * 0.48, 0.0, TAU, 40, Color("d4a72c"), 2.5, true)
	draw_set_transform(Vector2(size.x * 0.5, oy), 0.0, Vector2(s, s))
	var wide := 1.0
	var fx := 1.25
	if kind == "elf":
		fx = 1.0
	elif kind == "orc":
		fx = 1.45
	elif kind == "dwarf":
		fx = 1.4
	# cabello largo detrás
	if hair == "long":
		_poly(PackedVector2Array([Vector2(-0.3, -1.05), Vector2(0.3, -1.05), Vector2(0.34, -0.6), Vector2(0.24, -0.5), Vector2(-0.24, -0.5), Vector2(-0.34, -0.6)]), hair_c)
	BodyArt.torso(self, skin, fx * wide, 1.0)
	var hy := -0.86
	# orejas
	for sx in [-1.0, 1.0]:
		if kind == "elf":
			_poly(PackedVector2Array([Vector2(sx * 0.2, hy - 0.02), Vector2(sx * 0.46, hy - 0.2), Vector2(sx * 0.24, hy + 0.07)]), skin)
		elif kind == "orc":
			_poly(PackedVector2Array([Vector2(sx * 0.2, hy - 0.05), Vector2(sx * 0.4, hy - 0.16), Vector2(sx * 0.24, hy + 0.06)]), skin.darkened(0.1))
		else:
			_ell(Vector2(sx * 0.22, hy), 0.045, 0.07, skin.darkened(0.05))
	BodyArt.head(self, skin, 0.225 * (1.1 if kind == "orc" else 1.0), 0.285, hy)
	# cabello corto / casco de enano
	if hair == "short" or hair == "spiky":
		_poly(PackedVector2Array([Vector2(-0.23, hy - 0.08), Vector2(-0.18, hy - 0.26), Vector2(0, hy - 0.31), Vector2(0.18, hy - 0.26), Vector2(0.23, hy - 0.08), Vector2(0.14, hy - 0.16), Vector2(-0.14, hy - 0.16)]), hair_c)
	elif hair == "long":
		_poly(PackedVector2Array([Vector2(-0.23, hy - 0.04), Vector2(-0.19, hy - 0.27), Vector2(0, hy - 0.32), Vector2(0.19, hy - 0.27), Vector2(0.23, hy - 0.04), Vector2(0.1, hy - 0.17), Vector2(-0.1, hy - 0.17)]), hair_c)
	if kind == "dwarf":
		_poly(PackedVector2Array([Vector2(-0.25, hy - 0.06), Vector2(-0.2, hy - 0.27), Vector2(0, hy - 0.33), Vector2(0.2, hy - 0.27), Vector2(0.25, hy - 0.06), Vector2(-0.0, hy - 0.12)]), Color("9ca3af"))
	# ojos con ceja gruesa
	draw_rect(Rect2(-0.17, hy - 0.06, 0.34, 0.09), Color.WHITE)
	for sx in [-1.0, 1.0]:
		draw_circle(Vector2(sx * 0.085, hy - 0.015), 0.03, Color("201006"))
		draw_line(Vector2(sx * 0.17, hy - 0.1), Vector2(sx * 0.03, hy - 0.065), hair_c if hair != "bald" else skin.darkened(0.5), 0.045, true)
	draw_rect(Rect2(-0.17, hy - 0.06, 0.34, 0.09), INK, false, 0.018)
	# nariz y boca
	draw_line(Vector2(0, hy + 0.0), Vector2(0.02, hy + 0.09), skin.darkened(0.25), 0.03, true)
	draw_line(Vector2(-0.06, hy + 0.17), Vector2(0.06, hy + 0.17), INK, 0.022, true)
	if kind == "orc":
		for sx in [-1.0, 1.0]:
			_poly(PackedVector2Array([Vector2(sx * 0.07, hy + 0.15), Vector2(sx * 0.11, hy + 0.15), Vector2(sx * 0.09, hy + 0.06)]), Color("f1e3c8"))
	if beard == "trenzas" or beard == "full":
		_poly(PackedVector2Array([Vector2(-0.24, hy + 0.0), Vector2(-0.25, hy + 0.2), Vector2(-0.12, hy + 0.44), Vector2(0.12, hy + 0.44), Vector2(0.25, hy + 0.2), Vector2(0.24, hy + 0.0), Vector2(0.16, hy + 0.1), Vector2(-0.16, hy + 0.1)]), beard_c)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
