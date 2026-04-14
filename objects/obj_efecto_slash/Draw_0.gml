var progreso = tiempo_vida / tiempo_max;
draw_set_alpha(progreso);

var x1 = x + offset_x + lengthdir_x(largo, angulo);
var y1 = y + lengthdir_y(largo, angulo);
var x2 = x + offset_x - lengthdir_x(largo, angulo);
var y2 = y - lengthdir_y(largo, angulo);

// Capa exterior: rojo oscuro grueso
draw_set_color(make_color_rgb(180, 20, 20));
draw_line_width(x1, y1, x2, y2, 10);

// Capa media: rojo brillante
draw_set_color(make_color_rgb(255, 60, 60));
draw_line_width(x1, y1, x2, y2, 5);

// Capa interior: blanco para el brillo central
draw_set_color(c_white);
draw_line_width(x1, y1, x2, y2, 2);

// Destello en los extremos
draw_set_color(make_color_rgb(255, 150, 150));
draw_circle(x1, y1, 5 * progreso, false);
draw_circle(x2, y2, 5 * progreso, false);

draw_set_alpha(1);
draw_set_color(c_white);