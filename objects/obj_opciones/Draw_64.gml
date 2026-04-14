var gw = display_get_gui_width();
var gh = display_get_gui_height();
var cx = gw * 0.5;

draw_set_font(fnt_menu);
draw_set_halign(fa_center);

// ============================================================
//  FONDO
// ============================================================
draw_set_color(make_color_rgb(14, 10, 26));
draw_set_alpha(0.97);
draw_rectangle(0, 0, gw, gh, false);
draw_set_alpha(1);

// Barra de runas
draw_set_color(make_color_rgb(8, 5, 16));
draw_rectangle(0, 0, gw, 40, false);
draw_set_color(make_color_rgb(58, 42, 16));
draw_line(0, 40, gw, 40);
draw_set_color(make_color_rgb(60, 45, 25));
draw_text(cx, 7, "- MEGAFRACASADOS -");

// ============================================================
//  PANEL CENTRAL
// ============================================================
var pw = gw * 0.72;  // Ancho del panel
var px = cx - pw/2;  // X del panel
var py = 45;

// Fondo del panel con gradiente simulado
draw_set_color(make_color_rgb(20, 12, 34));
draw_rectangle(px, py, px+pw, gh-20, false);
draw_set_color(make_color_rgb(30, 16, 50));
draw_rectangle(px, py, px+pw, py+65, false); // Zona superior más clara

// ============================================================
//  TÍTULO
// ============================================================
draw_set_color(make_color_rgb(212, 168, 67));
draw_text(cx, py+18, "OPCIONES");
draw_set_color(make_color_rgb(106, 80, 48));
draw_text(cx, py+65, "- ESQUEMA DE CONTROLES -");

draw_set_color(make_color_rgb(80, 60, 20));
draw_set_alpha(0.5);
draw_line(cx-pw*0.45, py+54, cx+pw*0.45, py+54);
draw_set_alpha(1);

// ============================================================
//  TARJETAS DE PRESET
// ============================================================
var cw = pw * 0.29;   // Ancho de cada tarjeta
var ch = gh * 0.22;   // Alto de tarjeta
var gap = pw * 0.03;
var cy_cards = py+100;

card_x[0] = px + pw*0.03;
card_x[1] = px + pw*0.03 + cw + gap;
card_x[2] = px + pw*0.03 + (cw + gap)*2;
card_y_pos = cy_cards;
card_w = cw;
card_h = ch;

var pnames = ["FLECHAS","WASD","CUSTOM"];

for (var i = 0; i < 3; i++)
{
    var cx1 = card_x[i];
    var activo = (global.preset_activo == i);

    // Sombra interior si activo
    if (activo)
    {
        draw_set_color(make_color_rgb(26, 16, 46));
        draw_set_alpha(0.6);
        draw_rectangle(cx1+2, cy_cards+2, cx1+cw-2, cy_cards+ch-2, false);
        draw_set_alpha(1);
    }

    // Fondo tarjeta
    draw_set_color(activo ? make_color_rgb(24, 14, 42) : make_color_rgb(16, 10, 28));
    draw_rectangle(cx1, cy_cards, cx1+cw, cy_cards+ch, false);

    // Borde
    draw_set_color(activo ? make_color_rgb(212, 168, 67) : make_color_rgb(46, 30, 14));
    draw_rectangle(cx1, cy_cards, cx1+cw, cy_cards+ch, true);

    // Nombre
    draw_set_color(activo ? make_color_rgb(240, 192, 64) : make_color_rgb(160, 120, 60));
    draw_text(cx1+cw/2, cy_cards+10, pnames[i]);

    // Estrella activo
    if (activo)
    {
        draw_set_color(make_color_rgb(212, 168, 67));
        draw_set_halign(fa_right);
        draw_text(cx1+cw-8, cy_cards+10, "*");
        draw_set_halign(fa_center);
    }

    var kx = cx1 + cw/2;
    var ky = cy_cards + ch*0.28;	
    var ks = 22; // Tamaño de cada tecla

    if (i < 2) // FLECHAS o WASD
    {
        var mv = (i==0) ? ["^","<","v",">"] : ["W","A","S","D"];

        // Tecla arriba
        draw_set_color(make_color_rgb(26, 16, 52));
        draw_rectangle(kx-ks/2, ky, kx+ks/2, ky+ks, false);
        draw_set_color(make_color_rgb(90, 58, 130));
        draw_rectangle(kx-ks/2, ky, kx+ks/2, ky+ks, true);
        draw_set_color(make_color_rgb(180, 140, 210));
        draw_text(kx, ky-2, mv[0]);

        // Fila inferior: izq, abajo, der
        var row2y = ky + ks + 3;
        var offsets = [-ks-3, 0, ks+3];
        var labels = [mv[1], mv[2], mv[3]];
        for (var j = 0; j < 3; j++)
        {
            draw_set_color(make_color_rgb(26, 16, 52));
            draw_rectangle(kx+offsets[j]-ks/2, row2y, kx+offsets[j]+ks/2, row2y+ks, false);
            draw_set_color(make_color_rgb(90, 58, 130));
            draw_rectangle(kx+offsets[j]-ks/2, row2y, kx+offsets[j]+ks/2, row2y+ks, true);
            draw_set_color(make_color_rgb(180, 140, 210));
            draw_text(kx+offsets[j], row2y-3, labels[j]);
        }

        // Ataques
        var atk = (i==0) ? ["X","Z","C","F"] : ["J","K","L","I"];
        var atky = row2y + ks + 8;
        draw_set_color(make_color_rgb(100, 60, 50));
        draw_text(kx, atky, "ATAQUES");
        atky += 30;
        var atk_offsets = [-ks*1.5-4, -ks/2-1, ks/2+2, ks*1.5+5];
        for (var j = 0; j < 4; j++)
        {
            draw_set_color(make_color_rgb(80, 28, 20));
            draw_rectangle(kx+atk_offsets[j]-ks/2, atky, kx+atk_offsets[j]+ks/2, atky+ks, false);
            draw_set_color(make_color_rgb(120, 50, 36));
            draw_rectangle(kx+atk_offsets[j]-ks/2, atky, kx+atk_offsets[j]+ks/2, atky+ks, true);
            draw_set_color(make_color_rgb(220, 100, 80));
            draw_text(kx+atk_offsets[j], atky-3, atk[j]);
        }
    }
    else // CUSTOM
    {
        draw_set_color(make_color_rgb(60, 40, 80));
        draw_text(kx, ky+10, "[ CUSTOM ]");
        draw_set_color(make_color_rgb(70, 54, 88));
        draw_text(kx, ky+30, "Personaliza");
        draw_text(kx, ky+46, "cada tecla");
        draw_text(kx, ky+62, "tu mismo");
    }
}

// ============================================================
//  SECCIÓN CONFIGURAR TECLAS
// ============================================================
var ty = cy_cards + ch + 14;

draw_set_color(make_color_rgb(80, 60, 20));
draw_set_alpha(0.4);
draw_line(cx-pw*0.45, ty-6, cx+pw*0.45, ty-6);
draw_set_alpha(1);

draw_set_color(make_color_rgb(138, 106, 64));
draw_text(cx, ty+2, "CONFIGURAR TECLAS");

if (esperando_tecla)
{
    draw_set_color(make_color_rgb(212, 168, 67));
    draw_text(cx, ty+18, "PULSA LA TECLA QUE QUIERES ASIGNAR...");
}

// Grid de controles
ctrl_grid_y = ty + 34;
ctrl_fila_h = gh * 0.065;
var col1x = px + pw*0.03;
var col2x = cx + pw*0.03;
var fila_w = pw*0.465;

var knames = ["ARRIBA","ABAJO","IZQUIERDA","DERECHA","SALTAR",
              "ATAQUE 1","ATAQUE 2","ATAQUE 3","ATAQUE 4",
              "PARRY","CARGAR","ULTI"];

var kvals  = [global.arriba, global.abajo, global.izq, global.der, global.salto,
              global.punio, global.patada, global.proyectil, global.molotov,
              global.parry, global.cargar, global.mega];

var is_atk = [false,false,false,false,false,
              true,true,true,true,true,true,true];

for (var i = 0; i < 12; i++)
{
    var colx = (i mod 2 == 0) ? col1x : col2x;
    var fy   = ctrl_grid_y + floor(i/2) * ctrl_fila_h;
    var sel  = (fila_seleccionada == i && esperando_tecla);

    // Fondo
    draw_set_color(sel ? make_color_rgb(28, 18, 48) : make_color_rgb(14, 10, 24));
    draw_rectangle(colx, fy, colx+fila_w, fy+ctrl_fila_h-4, false);
    draw_set_color(sel ? make_color_rgb(212,168,67) : make_color_rgb(26, 20, 44));
    draw_rectangle(colx, fy, colx+fila_w, fy+ctrl_fila_h-4, true);

    // Label
    draw_set_halign(fa_left);
    draw_set_color(make_color_rgb(122, 100, 140));
    draw_text(colx+10, fy+ctrl_fila_h*0.25, knames[i]);

    // Cajita tecla
    var kbx = colx+fila_w-48;
    var kby = fy+3;
    var kbw = 44;
    var kbh = ctrl_fila_h-10;
    var kbg = is_atk[i] ? make_color_rgb(80,24,16) : make_color_rgb(22,14,42);
    var ktc = is_atk[i] ? make_color_rgb(210,90,70) : make_color_rgb(170,120,210);
    if (sel) { kbg=make_color_rgb(40,24,70); ktc=make_color_rgb(255,210,80); }

    draw_set_color(kbg);
    draw_rectangle(kbx, kby, kbx+kbw, kby+kbh, false);
    draw_set_color(is_atk[i] ? make_color_rgb(110,40,28) : make_color_rgb(52,32,80));
    draw_rectangle(kbx, kby, kbx+kbw, kby+kbh, true);

    draw_set_halign(fa_center);
    draw_set_color(ktc);
    if (sel)
        draw_text(kbx+kbw/2, kby+kbh*0.2, "...");
    else
        draw_text(kbx+kbw/2, kby+kbh*0.2, key_to_name(kvals[i]));
}

// ============================================================
//  BOTONES
// ============================================================
var bw = pw*0.17;
var bh = 32;
var by = ctrl_grid_y + 5*ctrl_fila_h + 10;
btn_cancelar_x = cx + pw*0.04;
btn_guardar_x  = btn_cancelar_x + bw + 10;
btn_y_pos = by;
btn_w = bw;

// Cancelar
draw_set_color(make_color_rgb(14,10,24));
draw_rectangle(btn_cancelar_x, by, btn_cancelar_x+bw, by+bh, false);
draw_set_color(make_color_rgb(46,30,14));
draw_rectangle(btn_cancelar_x, by, btn_cancelar_x+bw, by+bh, true);
draw_set_color(make_color_rgb(106,80,48));
draw_text(btn_cancelar_x+bw/2, by+8, "CANCELAR");

// Guardar
draw_set_color(make_color_rgb(22,14,38));
draw_rectangle(btn_guardar_x, by, btn_guardar_x+bw, by+bh, false);
draw_set_color(make_color_rgb(212,168,67));
draw_rectangle(btn_guardar_x, by, btn_guardar_x+bw, by+bh, true);
draw_set_color(make_color_rgb(212,168,67));
draw_text(btn_guardar_x+bw/2, by+8, "GUARDAR");

// Hint
draw_set_halign(fa_left);
draw_set_color(make_color_rgb(58,40,30));
draw_text(px+pw*0.03, by+30, "Haz click en una tecla para reasignarla");

draw_set_color(c_white);
draw_set_halign(fa_left);