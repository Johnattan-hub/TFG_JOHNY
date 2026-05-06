// Dibujar el menú en la sala de inicio
if (room != rm_menu) exit;

if (!menu_intro_done)
{
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(room_width * 0.5, room_height * 0.4, "Preparando el juego...");
    draw_text(room_width * 0.5, room_height * 0.5, "Espera un momento para continuar.");
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    exit;
}

var button_width = 250;
var button_height = 90;
var spacing = 30;
var total_w = array_length(menu_labels) * button_width + (array_length(menu_labels) - 1) * spacing;
var start_x = room_width * 0.5 - total_w * 0.5;
var y = room_height * 0.55;

// Título del menú
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(room_width * 0.5, room_height * 0.25, "MENU PRINCIPAL");

draw_set_color(c_black);
draw_set_alpha(0.45);
draw_rectangle(room_width * 0.5 - 300, y - 80, room_width * 0.5 + 300, y + button_height + 80, false);
draw_set_alpha(1);

for (var i = 0; i < array_length(menu_labels); i++)
{
    var bx = start_x + i * (button_width + spacing);
    var by = y - button_height * 0.5;
    var bx2 = bx + button_width;
    var by2 = by + button_height;

    if (i == menu_selected)
    {
        draw_set_color(c_yellow);
        draw_set_alpha(0.35);
        draw_rectangle(bx - 8, by - 8, bx2 + 8, by2 + 8, false);
        draw_set_alpha(1);
    }

    draw_set_color(c_gray);
    draw_rectangle(bx, by, bx2, by2, false);
    draw_set_color(c_white);
    draw_rectangle(bx, by, bx2, by2, true);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(bx + button_width * 0.5, by + button_height * 0.5, menu_labels[i]);
}

// Indicaciones de controles
var hint_y = y + button_height + 60;
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);
draw_text(room_width * 0.5, hint_y, "Usa ← y → para cambiar, ENTER para aceptar, o haz clic en un botón.");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
