event_inherited(); // Dibuja sprite + barra de vida del base

// ============================================================
//  BARRA DE STAMINA (solo el jugador la tiene)
// ============================================================
var barra_ancho = 50;
var barra_alto  = 6;
var barra_x = x - barra_ancho / 2;
var barra_y = y - 138;

draw_set_color(c_dkgray);
draw_rectangle(barra_x, barra_y, barra_x + barra_ancho, barra_y + barra_alto, false);

if (stamina > 0)
{
    draw_set_color(c_yellow);
    draw_rectangle(barra_x, barra_y, barra_x + (stamina/stamina_max)*barra_ancho, barra_y + barra_alto, false);
}
draw_set_color(c_white);

// ============================================================
//  DEBUG HITBOXES
// ============================================================
draw_set_alpha(0.5);

if (keyboard_check(global.patada))
{
    var cx = x+(55*sign(image_xscale)); var cy = y-18;
    draw_set_color(c_blue);
    draw_rectangle(cx-22, cy-7, cx+22, cy+7, false);
}
if (keyboard_check(global.mega))
{
    var cx = x+(80*sign(image_xscale)); var cy = y-64;
    draw_set_color(c_orange);
    draw_rectangle(cx-50, cy-40, cx+50, cy+40, false);
}
draw_set_alpha(1);
draw_set_color(c_white);