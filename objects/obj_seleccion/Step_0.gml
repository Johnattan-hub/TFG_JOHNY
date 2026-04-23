if (!variable_global_exists("dios_desbloqueado"))
    global.dios_desbloqueado = false;

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);
var total_chars = global.dios_desbloqueado ? 3 : 2;

if (mouse_check_button_pressed(mb_left))
{
    // --- Flechas P1 ---
    if (global.dios_desbloqueado)
    {
        if (mx > flecha_p1_izq_x && mx < flecha_p1_izq_x+flecha_w
        &&  my > flecha_y && my < flecha_y+flecha_h)
            p1_pagina = (p1_pagina - 1 + total_chars) mod total_chars;

        if (mx > flecha_p1_der_x && mx < flecha_p1_der_x+flecha_w
        &&  my > flecha_y && my < flecha_y+flecha_h)
            p1_pagina = (p1_pagina + 1) mod total_chars;

        // --- Flechas CPU ---
        if (mx > flecha_p2_izq_x && mx < flecha_p2_izq_x+flecha_w
        &&  my > flecha_y && my < flecha_y+flecha_h)
            cpu_pagina = (cpu_pagina - 1 + total_chars) mod total_chars;

        if (mx > flecha_p2_der_x && mx < flecha_p2_der_x+flecha_w
        &&  my > flecha_y && my < flecha_y+flecha_h)
            cpu_pagina = (cpu_pagina + 1) mod total_chars;
    }

    // --- Tarjetas P1 ---
    var p1_idx0 = (p1_pagina * 2) mod total_chars;
    var p1_idx1 = (p1_pagina * 2 + 1) mod total_chars;

    for (var i = 0; i < 2; i++)
    {
        var idx = (i == 0) ? p1_idx0 : p1_idx1;
        if (idx >= total_chars) continue;
        if (mx > cards_p1_x[i] && mx < cards_p1_x[i]+card_w
        &&  my > cards_y && my < cards_y+card_h)
            p1_sel = idx;
    }

    // --- Tarjetas CPU ---
    var p2_idx0 = (cpu_pagina * 2) mod total_chars;
    var p2_idx1 = (cpu_pagina * 2 + 1) mod total_chars;

    for (var i = 0; i < 2; i++)
    {
        var idx = (i == 0) ? p2_idx0 : p2_idx1;
        if (idx >= total_chars) continue;
        if (mx > cards_p2_x[i] && mx < cards_p2_x[i]+card_w
        &&  my > cards_y && my < cards_y+card_h)
            cpu_sel = idx;
    }

    // --- Botón VOLVER ---
    if (mx > btn_volver_x && mx < btn_volver_x+btn_ancho
    &&  my > btn_y_pos && my < btn_y_pos+32)
        room_goto(rm_menu);

    // --- Botón COMBATIR ---
    if (p1_sel >= 0 && cpu_sel >= 0)
    {
        if (mx > btn_luchar_x && mx < btn_luchar_x+btn_ancho
        &&  my > btn_y_pos && my < btn_y_pos+32)
        {
            global.p1_personaje  = p1_sel;
            global.cpu_personaje = cpu_sel;
            room_goto(rm_nivel_1);
        }
    }
}

if (keyboard_check_pressed(vk_escape))
    room_goto(rm_menu);