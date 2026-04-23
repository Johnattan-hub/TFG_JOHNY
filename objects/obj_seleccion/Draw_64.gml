if (!variable_global_exists("dios_desbloqueado"))
    global.dios_desbloqueado = false;
	

var gw = display_get_gui_width();
var gh = display_get_gui_height();
var cx = gw * 0.5;

draw_set_font(fnt_menu);
draw_set_halign(fa_center);

// ============================================================
//  FONDO
// ============================================================
draw_set_color(make_color_rgb(10, 7, 20));
draw_set_alpha(0.97);
draw_rectangle(0, 0, gw, gh, false);
draw_set_alpha(1);

// Barra runas
draw_set_color(make_color_rgb(8, 5, 16));
draw_rectangle(0, 0, gw, 28, false);
draw_set_color(make_color_rgb(58, 42, 16));
draw_line(0, 28, gw, 28);
draw_set_color(make_color_rgb(60, 45, 25));
draw_text(cx, 7, "- MEGAFRACASADOS -");

// ============================================================
//  TÍTULO
// ============================================================
draw_set_color(make_color_rgb(212, 168, 67));
draw_text(cx, 46, "SELECCION DE LUCHADOR");
draw_set_color(make_color_rgb(106, 80, 48));
draw_text(cx, 66, "- ELIGE TU DESTINO -");

draw_set_color(make_color_rgb(80, 60, 20));
draw_set_alpha(0.4);
draw_line(cx - gw*0.35, 82, cx + gw*0.35, 82);
draw_set_alpha(1);

// ============================================================
//  TARJETAS DE SELECCIÓN CON FLECHAS
// ============================================================
card_w = gw * 0.18;
card_h = gh * 0.28;
cards_y = 92;

cards_p1_x[0] = cx - gw*0.38;
cards_p1_x[1] = cx - gw*0.38 + card_w + 12;
cards_p2_x[0] = cx + gw*0.08;
cards_p2_x[1] = cx + gw*0.08 + card_w + 12;

// Etiquetas
draw_set_color(make_color_rgb(74, 144, 212));
draw_text(cx - gw*0.22, cards_y - 16, "- JUGADOR 1 -");
draw_set_color(make_color_rgb(212, 74, 74));
draw_text(cx + gw*0.22, cards_y - 16, "- CPU -");

// Personajes disponibles según desbloqueo
var total_chars = global.dios_desbloqueado ? 3 : 2;
var char_nombres = ["ORIGINAL", "RECOLOR", "DIOS"];
var char_sprites_p1 = [spr_player_idle, spr_player_idle_1, spr_dios];
var char_sprites_p2 = [spr_enemy, spr_enemy, spr_dios];

// Calcular qué dos personajes mostrar según la página
var p1_idx0 = (p1_pagina * 2) mod total_chars;
var p1_idx1 = (p1_pagina * 2 + 1) mod total_chars;
var p2_idx0 = (cpu_pagina * 2) mod total_chars;
var p2_idx1 = (cpu_pagina * 2 + 1) mod total_chars;

// --- TARJETAS JUGADOR 1 ---
for (var i = 0; i < 2; i++)
{
    var idx = (i == 0) ? p1_idx0 : p1_idx1;
    if (idx >= total_chars) continue; // No mostrar si no hay personaje

    var cx1    = cards_p1_x[i];
    var sel_p1 = (p1_sel == idx);
    var spr    = char_sprites_p1[idx];
    var esc    = (card_h * 0.65) / sprite_get_height(spr);

    draw_set_color(sel_p1 ? make_color_rgb(14,24,44) : color_card);
    draw_rectangle(cx1, cards_y, cx1+card_w, cards_y+card_h, false);
    draw_set_color(sel_p1 ? make_color_rgb(74,144,212) : make_color_rgb(40,28,14));
    draw_rectangle(cx1, cards_y, cx1+card_w, cards_y+card_h, true);

    draw_sprite_ext(spr, 0, cx1+card_w/2, cards_y+card_h*0.75, esc, esc, 0, c_white, 1);

    draw_set_color(sel_p1 ? make_color_rgb(100,180,255) : make_color_rgb(140,110,80));
    draw_text(cx1+card_w/2, cards_y+card_h*0.88, char_nombres[idx]);
}

// --- TARJETAS CPU ---
for (var i = 0; i < 2; i++)
{
    var idx = (i == 0) ? p2_idx0 : p2_idx1;
    if (idx >= total_chars) continue;

    var cx2    = cards_p2_x[i];
    var sel_c  = (cpu_sel == idx);
    var spr    = char_sprites_p2[idx];
    var esc    = (card_h * 0.65) / sprite_get_height(spr);

    draw_set_color(sel_c ? make_color_rgb(44,14,14) : color_card);
    draw_rectangle(cx2, cards_y, cx2+card_w, cards_y+card_h, false);
    draw_set_color(sel_c ? make_color_rgb(212,74,74) : make_color_rgb(40,28,14));
    draw_rectangle(cx2, cards_y, cx2+card_w, cards_y+card_h, true);

    draw_sprite_ext(spr, 0, cx2+card_w/2, cards_y+card_h*0.75, esc, esc, 0, c_white, 1);

    draw_set_color(sel_c ? make_color_rgb(255,120,120) : make_color_rgb(140,110,80));
    draw_text(cx2+card_w/2, cards_y+card_h*0.88, char_nombres[idx]);
}

// --- FLECHAS JUGADOR 1 (solo si hay más de 2 personajes) ---
if (global.dios_desbloqueado)
{
    // Flecha izquierda P1
    flecha_p1_izq_x = cards_p1_x[0] - 24;
    flecha_p1_der_x = cards_p1_x[1] + card_w + 4;
    flecha_p2_izq_x = cards_p2_x[0] - 24;
    flecha_p2_der_x = cards_p2_x[1] + card_w + 4;
    flecha_y = cards_y + card_h/2 - 12;
    flecha_h = 24;
    flecha_w = 20;

    // Flechas P1
    draw_set_color(make_color_rgb(212, 168, 67));
    draw_rectangle(flecha_p1_izq_x, flecha_y, flecha_p1_izq_x+flecha_w, flecha_y+flecha_h, true);
    draw_set_halign(fa_center);
    draw_text(flecha_p1_izq_x+flecha_w/2, flecha_y+4, "<");

    draw_rectangle(flecha_p1_der_x, flecha_y, flecha_p1_der_x+flecha_w, flecha_y+flecha_h, true);
    draw_text(flecha_p1_der_x+flecha_w/2, flecha_y+4, ">");

    // Flechas CPU
    draw_rectangle(flecha_p2_izq_x, flecha_y, flecha_p2_izq_x+flecha_w, flecha_y+flecha_h, true);
    draw_text(flecha_p2_izq_x+flecha_w/2, flecha_y+4, "<");

    draw_rectangle(flecha_p2_der_x, flecha_y, flecha_p2_der_x+flecha_w, flecha_y+flecha_h, true);
    draw_text(flecha_p2_der_x+flecha_w/2, flecha_y+4, ">");
}

// ============================================================
//  VS EN EL CENTRO
// ============================================================
var vs_y = cards_y + card_h*0.4;
draw_set_color(make_color_rgb(20, 12, 34));
draw_rectangle(cx-30, vs_y-20, cx+30, vs_y+24, false);
draw_set_color(make_color_rgb(212, 168, 67));
draw_rectangle(cx-30, vs_y-20, cx+30, vs_y+24, true);
draw_set_color(make_color_rgb(212, 168, 67));
draw_text(cx, vs_y-10, "VS");

// ============================================================
//  PREVIEW DE SELECCIÓN
// ============================================================
var prev_y = cards_y + card_h + 16;
var prev_w = gw * 0.3;
var prev_h = gh * 0.16;
var prev_x1 = cx - gw*0.38;
var prev_x2 = cx + gw*0.08;

// Preview P1
draw_set_color(make_color_rgb(14, 10, 24));
draw_rectangle(prev_x1, prev_y, prev_x1+prev_w, prev_y+prev_h, false);
draw_set_color(make_color_rgb(74, 144, 212));
draw_rectangle(prev_x1, prev_y, prev_x1+prev_w, prev_y+2, false); // Línea superior azul

draw_set_color(make_color_rgb(74, 144, 212));
draw_text(prev_x1+prev_w/2, prev_y+8, p1_sel >= 0 ? "LUCHADOR" : "???");
draw_set_color(make_color_rgb(50, 90, 150));
draw_text(prev_x1+prev_w/2, prev_y+24, "JUGADOR 1");

// Preview CPU
draw_set_color(make_color_rgb(14, 10, 24));
draw_rectangle(prev_x2, prev_y, prev_x2+prev_w, prev_y+prev_h, false);
draw_set_color(make_color_rgb(212, 74, 74));
draw_rectangle(prev_x2, prev_y, prev_x2+prev_w, prev_y+2, false); // Línea superior roja

draw_set_color(make_color_rgb(212, 74, 74));
draw_text(prev_x2+prev_w/2, prev_y+8, cpu_sel >= 0 ? "LUCHADOR" : "???");
draw_set_color(make_color_rgb(150, 50, 50));
draw_text(prev_x2+prev_w/2, prev_y+24, "CPU");

// ============================================================
//  BOTONES
// ============================================================
var btn_y = prev_y + prev_h + 12;
var btn_w = gw * 0.14;
btn_volver_x  = cx - btn_w - 8;
btn_luchar_x  = cx + 8;
btn_y_pos = btn_y;
btn_ancho = btn_w;

// Volver
draw_set_color(make_color_rgb(14, 10, 24));
draw_rectangle(btn_volver_x, btn_y, btn_volver_x+btn_w, btn_y+32, false);
draw_set_color(make_color_rgb(46, 30, 14));
draw_rectangle(btn_volver_x, btn_y, btn_volver_x+btn_w, btn_y+32, true);
draw_set_color(make_color_rgb(106, 80, 48));
draw_text(btn_volver_x+btn_w/2, btn_y+8, "VOLVER");

// Luchar (solo activo si los dos han seleccionado)
var listo = (p1_sel >= 0 && cpu_sel >= 0);
draw_set_color(make_color_rgb(20, 14, 36));
draw_rectangle(btn_luchar_x, btn_y, btn_luchar_x+btn_w, btn_y+32, false);
draw_set_color(listo ? make_color_rgb(212,168,67) : make_color_rgb(60,50,30));
draw_rectangle(btn_luchar_x, btn_y, btn_luchar_x+btn_w, btn_y+32, true);
draw_set_color(listo ? make_color_rgb(212,168,67) : make_color_rgb(80,65,40));
draw_text(btn_luchar_x+btn_w/2, btn_y+8, "COMBATIR");

draw_set_color(c_white);
draw_set_halign(fa_left);