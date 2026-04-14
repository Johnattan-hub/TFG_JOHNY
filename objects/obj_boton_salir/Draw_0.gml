draw_self(); // Esto dibuja tu botón (el portal)

// 1. Cargamos la fuente grande que acabas de crear
draw_set_font(fnt_menu);

// 2. Alineamos el texto al centro
draw_set_halign(fa_center); 
draw_set_valign(fa_middle); 

// --- TRUCO PRO: Sombra negra para que resalte ---
draw_set_color(c_black);
// Dibujamos el texto un poco movido (x+3, y+3) en negro
draw_text(x + 1, y + 1, "SALIR DEL\nJUEGO"); 
draw_text(x + 2, y + 2, "SALIR DEL\nJUEGO"); 

// 3. Establecemos el color de la letra principal
// Puedes usar c_yellow, c_red, c_aqua, c_orange...
draw_set_color(c_white); 

// Dibujamos el texto normal en el centro
draw_text(x, y, "SALIR DEL\nJUEGO"); 

// 4. Limpieza: Restauramos los valores por si acaso para no romper otros textos
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1); // Restaura la fuente por defecto
draw_set_color(c_white); // Restaura el color