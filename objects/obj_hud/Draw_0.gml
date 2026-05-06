// HUD para combate: muestra HP/stamina de ambos fighters
// Se apoya en instancias existentes: obj_player y obj_enemy.

function _draw_bar(_x,_y,_w,_h,_value,_max,_bg,_fg,_label)
{
    draw_set_color(_bg);
    draw_rectangle(_x, _y, _x + _w, _y + _h, false);

    var t = 0;
    if (_max > 0) t = clamp(_value / _max, 0, 1);
    draw_set_color(_fg);
    draw_rectangle(_x, _y, _x + _w * t, _y + _h, false);

    draw_set_color(c_white);
    draw_rectangle(_x, _y, _x + _w, _y + _h, true);

    if (string_length(_label) > 0)
    {
        draw_set_halign(fa_left);
        draw_set_valign(fa_middle);
        draw_text(_x + 6, _y + _h * 0.5, _label);
    }
}

var p = instance_exists(obj_player) ? instance_nearest(x, y, obj_player) : noone;
var e = instance_exists(obj_enemy)  ? instance_nearest(x, y, obj_enemy)  : noone;

var bar_w = 260;
var bar_h = 18;
var pad = 18;

// Zonas HUD: superior izquierda (jugador) y superior derecha (enemigo)
var px = pad;
var py = pad;
var ex = room_width - pad - bar_w;
var ey = pad;

// Fondo semitransparente
draw_set_alpha(0.35);
draw_set_color(c_black);
draw_rectangle(0, 0, room_width, 90, false);
draw_set_alpha(1);

if (p != noone)
{
    var hpv = p.hp;
    var hpm = p.hp_max;
    var stv = p.stamina;
    var stm = p.stamina_max;
    
    _draw_bar(px, py, bar_w, bar_h, hpv, hpm, c_dkgray, c_red, "HP");
    _draw_bar(px, py + bar_h + 8, bar_w, bar_h, stv, stm, c_dkgray, c_blue, "ST");

    // Parry cue
    if (p.parry_activo > 0)
    {
        draw_set_color(c_aqua);
        draw_set_alpha(0.5);
        draw_rectangle(px + bar_w + 8, py, px + bar_w + 28, py + bar_h, false);
        draw_set_alpha(1);
    }
}

if (e != noone)
{
    // Enemigo solo tiene hp en su Create actual, no stamina.
    // Se dibuja stamina como 0 y se evita que haga cosas raras.
    var hpv2 = e.hp;
    var hpm2 = e.hp_max;
    if (hpm2 <= 0) hpm2 = 10;

    _draw_bar(ex, ey, bar_w, bar_h, hpv2, hpm2, c_dkgray, c_red, "HP");
    _draw_bar(ex, ey + bar_h + 8, bar_w, bar_h, 0, 1, c_dkgray, c_blue, "CPU");
}

