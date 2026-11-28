extends Control
## Fondo de pergamino con borde rasgado y degradado (estilo Swords & Sandals).

var seed_v := 1


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	resized.connect(queue_redraw)


func _edge() -> PackedVector2Array:
	var w := size.x
	var h := size.y
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_v + int(w) * 7 + int(h)
	var pts := PackedVector2Array()
	var step := 16.0
	var j := 4.0
	var n := maxi(2, int(w / step))
	for i in n + 1:
		pts.append(Vector2(w * i / n, rng.randf_range(0, j)))
	n = maxi(2, int(h / step))
	for i in range(1, n + 1):
		pts.append(Vector2(w - rng.randf_range(0, j), h * i / n))
	n = maxi(2, int(w / step))
	for i in range(n - 1, -1, -1):
		pts.append(Vector2(w * i / n, h - rng.randf_range(0, j)))
	n = maxi(2, int(h / step))
	for i in range(n - 1, 0, -1):
		pts.append(Vector2(rng.randf_range(0, j), h * i / n))
	return pts


func _draw() -> void:
	# panel oscuro con marco dorado doble y remaches (estilo elegante)
	var r := Rect2(Vector2.ZERO, size)
	var bg := StyleBoxFlat.new()
	bg.bg_color = Color("1d120d")
	bg.set_corner_radius_all(18)
	bg.shadow_size = 10
	bg.shadow_color = Color(0, 0, 0, 0.6)
	draw_style_box(bg, r)
	# degradado suave arriba
	var top := StyleBoxFlat.new()
	top.bg_color = Color(0.45, 0.28, 0.14, 0.10)
	top.corner_radius_top_left = 18
	top.corner_radius_top_right = 18
	draw_style_box(top, Rect2(3, 3, size.x - 6, minf(size.y * 0.3, 140.0)))
	var o := StyleBoxFlat.new()
	o.draw_center = false
	o.border_color = Color("d4a72c")
	o.set_border_width_all(3)
	o.set_corner_radius_all(18)
	draw_style_box(o, r)
	var inn := StyleBoxFlat.new()
	inn.draw_center = false
	inn.border_color = Color(0.83, 0.65, 0.17, 0.4)
	inn.set_border_width_all(1)
	inn.set_corner_radius_all(13)
	draw_style_box(inn, r.grow(-8))
	for c in [Vector2(14, 14), Vector2(size.x - 14, 14), Vector2(14, size.y - 14), Vector2(size.x - 14, size.y - 14)]:
		draw_circle(c, 4.0, Color("1a0e05"))
		draw_circle(c, 2.6, Color("d4a72c"))
