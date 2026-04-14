// Círculo blanco que se vuelve más transparente conforme desaparece
	draw_set_color(c_white);
	draw_set_alpha(tiempo_vida / 15); // 1.0 al nacer, 0.0 al morir
	draw_circle(x, y, radio, false);
	draw_set_alpha(1);
	draw_set_color(c_white);