draw_self(); // Esto dibuja el rectángulo azul

draw_set_halign(fa_center); // Alinea el texto al centro horizontal
draw_set_valign(fa_middle); // Alinea el texto al centro vertical
draw_set_color(c_white);    // Pone el texto en blanco

// Aquí escribimos lo que pone en el botón
draw_text(x, y, "SALIR DEL JUEGO"); 

// Restauramos por si acaso
draw_set_halign(fa_left);
draw_set_valign(fa_top);