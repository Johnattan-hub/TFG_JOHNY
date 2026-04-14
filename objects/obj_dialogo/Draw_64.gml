var gw = display_get_gui_width();
var gh = display_get_gui_height();
draw_set_font(fnt_menu);

// FONDO
draw_set_color(make_color_rgb(10, 7, 20));
draw_set_alpha(0.95);
draw_rectangle(0, 0, gw, gh, false);
draw_set_alpha(1);




// SPRITES
var char_y    = gh - 160;
var escala_p1 = (gh * 0.55) / sprite_get_height(spr_player_idle);
var escala_p2 = (gh * 0.55) / sprite_get_height(spr_enemy);
var escala_p3 = (gh * 0.55) / sprite_get_height(spr_dios);

if (dialogo_terminado)
{
    // Última línea es quien[10] = 2 (Dios), así que mostramos dios a la derecha
    draw_sprite_ext(spr_p1[total_lineas-1], 0, gw*0.18, char_y, escala_p1, escala_p1, 0, c_white, 1);
    draw_sprite_ext(spr_p3[total_lineas-1], 0, gw*0.82, char_y, -escala_p3, escala_p3, 0, c_white, 1);
}
else
{
    // Jugador siempre a la izquierda
    var p1_alpha = (quien[linea] == 0) ? 1 : 0.3;
    draw_sprite_ext(spr_p1[linea], 0, gw*0.18, char_y, escala_p1, escala_p1, 0, c_white, p1_alpha);

    // Derecha: Dios si quien==2, enemigo si no
    if (quien[linea] == 2)
    {
        draw_sprite_ext(spr_p3[linea], 0, gw*0.82, char_y, -escala_p3, escala_p3, 0, c_white, 1);
    }
    else
    {
        var p2_alpha = (quien[linea] == 1) ? 1 : 0.3;
        draw_sprite_ext(spr_p2[linea], 0, gw*0.82, char_y, -escala_p2, escala_p2, 0, c_white, p2_alpha);
    }
}

// CAJA DE DIÁLOGO
var box_y = gh - 155;
draw_set_color(make_color_rgb(13, 10, 26));
draw_rectangle(0, box_y, gw, gh, false);
draw_set_color(make_color_rgb(58, 42, 16));
draw_line(0, box_y, gw, box_y);
draw_set_color(make_color_rgb(212, 168, 67));
draw_set_alpha(0.6);
draw_line(8,    box_y+4,  24,   box_y+4);
draw_line(8,    box_y+4,  8,    box_y+16);
draw_line(gw-8, box_y+4,  gw-24, box_y+4);
draw_line(gw-8, box_y+4,  gw-8,  box_y+16);
draw_set_alpha(1);

// ETIQUETA DEL NOMBRE
if (!dialogo_terminado)
{
    var es_jugador = (quien[linea] == 0);
    var col_nombre    = c_white;
    var col_fondo_tag = make_color_rgb(14, 14, 14);

    if (es_jugador)
    {
        col_nombre    = make_color_rgb(74, 144, 212);
        col_fondo_tag = make_color_rgb(14, 24, 44);
    }
    else if (quien[linea] == 1)
    {
        col_nombre    = make_color_rgb(212, 74, 74);
        col_fondo_tag = make_color_rgb(44, 14, 14);
    }
    else if (quien[linea] == 2)
    {
        col_nombre    = make_color_rgb(74, 212, 74);
        col_fondo_tag = make_color_rgb(14, 44, 14);
    }

    var nombre_actual = nombre[linea];
    draw_set_color(col_fondo_tag);
    draw_rectangle(16, box_y+8, 16 + string_width(nombre_actual) + 24, box_y+40, false);
    draw_set_color(col_nombre);
    draw_rectangle(16, box_y+8, 16 + string_width(nombre_actual) + 24, box_y+40, true);
    draw_set_halign(fa_left);
    draw_set_color(col_nombre);
    draw_text(28, box_y+11, nombre_actual);
}

// TEXTO
draw_set_color(make_color_rgb(200, 185, 155));
if (dialogo_terminado)
    draw_text_ext(20, box_y+45, "[ COMENZANDO COMBATE... ]", -1, gw-40);
else
    draw_text_ext(20, box_y+45, texto_mostrado, -1, gw-40);

// INDICADOR CONTINUAR
if (puede_avanzar && !dialogo_terminado && parpadeo_timer < 30)
{
    draw_set_halign(fa_right);
    draw_set_color(make_color_rgb(106, 80, 48));
    draw_text(gw-16, gh-30, "[ ESPACIO / CLIC PARA CONTINUAR ]");
}

draw_set_halign(fa_left);
draw_set_color(c_white);