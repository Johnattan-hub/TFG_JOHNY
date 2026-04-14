// ============================================================
//  DIBUJAR LA BOTELLA (placeholder sin sprite)
// ============================================================

// Cuerpo de la botella (líquido naranja)
	draw_set_color(c_orange);
	draw_rectangle(x - 4, y - 10, x + 4, y + 10, false);

// Mecha encendida encima (parpadea entre rojo y amarillo)
	draw_set_color(choose(c_red, c_yellow));
	draw_circle(x, y - 12, 4, false);

	draw_set_color(c_white);