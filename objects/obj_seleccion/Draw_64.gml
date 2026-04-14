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
//  TARJETAS DE SELECCIÓN
// ============================================================
card_w = gw * 0.18;
card_h = gh * 0.28;
cards_y = 92;

// Posiciones X de las tarjetas de cada lado
cards_p1_x[0] = cx - gw*0.38;
cards_p1_x[1] = cx - gw*0.38 + card_w + 12;
cards_p2_x[0] = cx + gw*0.08;
cards_p2_x[1] = cx + gw*0.08 + card_w + 12;

var nombres  = ["ORIGINAL", "RECOLOR"];
var colores  = [make_color_rgb(74,144,212), make_color_rgb(180,80,180)];

// --- Etiquetas de lado ---
draw_set_color(make_color_rgb(74, 144, 212));
draw_text(cx - gw*0.22, cards_y - 16, "- JUGADOR 1 -");
draw_set_color(make_color_rgb(212, 74, 74));
draw_text(cx + gw*0.22, cards_y - 16, "- CPU -");

for (var i = 0; i < 2; i++)
{
    // --- Tarjeta JUGADOR 1 ---
    var cx1 = cards_p1_x[i];
    var sel_p1 = (p1_sel == i);

    // Fondo tarjeta
    draw_set_color(sel_p1 ? make_color_rgb(14,24,44) : color_card);
    draw_rectangle(cx1, cards_y, cx1+card_w, cards_y+card_h, false);
    draw_set_color(sel_p1 ? make_color_rgb(74,144,212) : make_color_rgb(40,28,14));
    draw_rectangle(cx1, cards_y, cx1+card_w, cards_y+card_h, true);

    // Sprite del jugador centrado en la tarjeta
    var sprite_x = cx1 + card_w/2;
    var sprite_y = cards_y + card_h*0.75;
    var sprite_escala = (card_h * 0.65) / sprite_get_height(spr_player_idle);

    // Recolor si es el segundo personaje
    if (i == 1)
        draw_sprite_ext(spr_player_idle_1, 0, sprite_x, sprite_y,
                        sprite_escala, sprite_escala,
                        0, c_white, 1);
    else
        draw_sprite_ext(spr_player_idle, 0, sprite_x, sprite_y,
                        sprite_escala, sprite_escala,
                        0, c_white, 1);

    // Nombre
    if (i == 1)
{
    draw_set_color(sel_p1 ? make_color_rgb(255,80,80) : make_color_rgb(140,80,80));
    draw_text(cx1+card_w/2, cards_y+card_h*0.88, "RECOLOR");
}
else
{
    draw_set_color(sel_p1 ? make_color_rgb(255,120,120) : make_color_rgb(140,110,80));
    draw_text(cx1+card_w/2, cards_y+card_h*0.88, "ORIGINAL");
}

    // --- Tarjeta CPU ---
    var cx2 = cards_p2_x[i];
    var sel_cpu = (cpu_sel == i);

    draw_set_color(sel_cpu ? make_color_rgb(44,14,14) : color_card);
    draw_rectangle(cx2, cards_y, cx2+card_w, cards_y+card_h, false);
    draw_set_color(sel_cpu ? make_color_rgb(212,74,74) : make_color_rgb(40,28,14));
    draw_rectangle(cx2, cards_y, cx2+card_w, cards_y+card_h, true);

    // Sprite del enemigo centrado en la tarjeta
    var sprite_x2 = cx2 + card_w/2;
    var sprite_escala2 = (card_h * 0.65) / sprite_get_height(spr_enemy);

    if (i == 1)
        draw_sprite_ext(spr_enemy, 0, sprite_x2, sprite_y,
                        sprite_escala2, sprite_escala2,
                        0, make_color_rgb(220,80,80), 1);
    else
        draw_sprite_ext(spr_enemy, 0, sprite_x2, sprite_y,
                        sprite_escala2, sprite_escala2,
                        0, c_white, 1);

    
    if (i == 1){ 
        draw_set_color(sel_cpu ? make_color_rgb(255,80,80) : make_color_rgb(140,80,80));
        draw_text(cx2+card_w/2, cards_y+card_h*0.88, "RECOLOR");
	}else{
		draw_set_color(sel_cpu ? make_color_rgb(255,120,120) : make_color_rgb(140,110,80));
		draw_text(cx2+card_w/2, cards_y+card_h*0.88, "ORIGINAL");
	}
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