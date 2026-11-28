extends Control
## Viñeta ilustrada para las pantallas de historia: arcos de piedra, antorchas y bruma teñida por capítulo.

var tint := Color("b45309")
var seed_v := 1


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	custom_minimum_size = Vector2(0, 210)
	clip_contents = true


func _draw() -> void:
	var w := size.x
	var h := size.y
	var r := Rect2(0, 0, w, h)
	# cielo/pared con degradado vertical
	var top := tint.darkened(0.78)
	var bot := tint.darkened(0.35)
	var strips := 24
	for i in strips:
		var t := float(i) / strips
		draw_rect(Rect2(0, h * t, w, h / strips + 1.0), top.lerp(bot, pow(t, 1.3)))
	# sol/halo detrás
	for k in 6:
		draw_circle(Vector2(w * 0.5, h * 0.62), h * (0.62 - k * 0.09), Color(tint.lightened(0.3).r, tint.lightened(0.3).g, tint.lightened(0.3).b, 0.07))
	# arcos
	var n := 5
	var aw := w / n
	for i in n:
		var x0 := i * aw
		var pts := PackedVector2Array()
		pts.append(Vector2(x0 + 6, h))
		pts.append(Vector2(x0 + 6, h * 0.5))
		for s in 13:
			var a := PI + PI * float(s) / 12.0
			pts.append(Vector2(x0 + aw * 0.5 + cos(a) * (aw * 0.5 - 6), h * 0.5 + sin(a) * h * 0.3))
		pts.append(Vector2(x0 + aw - 6, h))
		draw_colored_polygon(pts, Color(0.04, 0.02, 0.02, 0.78))
		var line := pts.duplicate()
		draw_polyline(line, Color(0.83, 0.65, 0.17, 0.5), 2.0, true)
	# columnas
	for i in n + 1:
		draw_rect(Rect2(i * aw - 7, h * 0.46, 14, h * 0.6), Color("2a1a12"))
		draw_rect(Rect2(i * aw - 7, h * 0.46, 14, h * 0.6), Color(0.83, 0.65, 0.17, 0.55), false, 1.5)
	# antorchas con resplandor
	for tx in [w * 0.17, w * 0.83]:
		for k in 5:
			draw_circle(Vector2(tx, h * 0.34), 44.0 - k * 8.0, Color(1.0, 0.65, 0.2, 0.05 + k * 0.015))
		draw_rect(Rect2(tx - 3, h * 0.38, 6, 34), Color("3b2314"))
		draw_colored_polygon(PackedVector2Array([Vector2(tx - 9, h * 0.38), Vector2(tx + 9, h * 0.38), Vector2(tx + 5, h * 0.3), Vector2(tx, h * 0.2), Vector2(tx - 5, h * 0.3)]), Color("fb923c"))
		draw_colored_polygon(PackedVector2Array([Vector2(tx - 4, h * 0.37), Vector2(tx + 4, h * 0.37), Vector2(tx, h * 0.27)]), Color("fde047"))
	# suelo
	draw_rect(Rect2(0, h * 0.86, w, h * 0.14), Color("1a0e08"))
	draw_line(Vector2(0, h * 0.86), Vector2(w, h * 0.86), Color(0.83, 0.65, 0.17, 0.6), 2.0)
	# viñeta oscura en los bordes y marco
	for i in 12:
		draw_rect(Rect2(0, h - i * 3 - 3, w, 3), Color(0, 0, 0, 0.0))
	draw_rect(r, Color("d4a72c"), false, 3.0)
	draw_rect(r.grow(-5), Color(0.83, 0.65, 0.17, 0.35), false, 1.0)
