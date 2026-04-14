draw_self();

draw_set_font(fnt_menu);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Sombra (doble pasada desplazada para grosor)
draw_set_color(c_black);
draw_text(x + 1, y + 1, "VS CPU");
draw_text(x + 2, y + 2, "VS CPU");

// Texto principal
draw_set_color(c_white);
draw_text(x, y, "VS CPU");

// Restaurar valores por defecto
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);
draw_set_color(c_white);