var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

if (mouse_check_button_pressed(mb_left))
{
    // --- Tarjetas JUGADOR 1 ---
    for (var i = 0; i < 2; i++)
    {
        if (mx > cards_p1_x[i] && mx < cards_p1_x[i]+card_w
        &&  my > cards_y && my < cards_y+card_h)
            p1_sel = i;

        // --- Tarjetas CPU ---
        if (mx > cards_p2_x[i] && mx < cards_p2_x[i]+card_w
        &&  my > cards_y && my < cards_y+card_h)
            cpu_sel = i;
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