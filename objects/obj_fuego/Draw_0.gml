// ============================================================
//  DIBUJAR EL FUEGO (placeholder sin sprite)
// ============================================================

// Óvalo exterior: color aleatorio entre rojo, naranja y amarillo (efecto parpadeo)
	draw_set_color(choose(c_red, c_orange, c_yellow));
	draw_ellipse(x - 30, y - 10, x + 30, y + 5, false);

// Óvalo interior amarillo para dar sensación de volumen
	draw_set_color(c_yellow);
	draw_ellipse(x - 15, y - 5, x + 15, y, false);

	draw_set_color(c_white);