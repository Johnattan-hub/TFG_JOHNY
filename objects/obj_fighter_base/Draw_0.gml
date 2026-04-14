draw_self();

// ============================================================
//  BARRA DE VIDA
// ============================================================
var barra_ancho = 50;
var barra_alto  = 6;
var barra_x = x - barra_ancho / 2;
var barra_y = y - 148;

draw_set_color(c_dkgray);
draw_rectangle(barra_x, barra_y, barra_x + barra_ancho, barra_y + barra_alto, false);

if (hp > 0)
{
    if (hp > hp_max * 0.6)       draw_set_color(c_green);
    else if (hp > hp_max * 0.3)  draw_set_color(c_yellow);
    else                         draw_set_color(c_red);

    draw_rectangle(barra_x, barra_y, barra_x + (hp / hp_max) * barra_ancho, barra_y + barra_alto, false);
}
draw_set_color(c_white);