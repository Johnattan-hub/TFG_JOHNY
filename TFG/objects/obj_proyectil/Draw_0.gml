var ancho = 20;
var alto = 10;

var x1 = x - (ancho / 2);
var y1 = y - (alto / 2);
var x2 = x + (ancho / 2);
var y2 = y + (alto / 2);

// Dibujar el proyectil en VERDE sólido
draw_set_color(c_green);
draw_rectangle(x1, y1, x2, y2, false);
draw_set_color(c_white); // Restaurar el color