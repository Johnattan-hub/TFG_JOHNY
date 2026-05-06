// MENU ROOM: mostrar botones en horizontal y permitir selección por teclado
if (room == rm_menu)
{
    if (!menu_intro_done)
    {
        menu_intro_timer -= 1;
        if (menu_intro_timer <= 0)
        {
            menu_intro_done = true;
            menu_selected = 0;
        }
    }
    else
    {
        if (keyboard_check_pressed(vk_right))
        {
            menu_selected = (menu_selected + 1) mod array_length(menu_labels);
        }
        else if (keyboard_check_pressed(vk_left))
        {
            menu_selected = (menu_selected + array_length(menu_labels) - 1) mod array_length(menu_labels);
        }

        if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_numpadenter))
        {
            if (menu_selected == 0)
            {
                room_goto(rm_nivel_1);
            }
            else if (menu_selected == 1)
            {
                show_message("Modo historia no disponible todavía.");
            }
            else if (menu_selected == 2)
            {
                show_message("Opciones aún no disponibles.");
            }
            else if (menu_selected == 3)
            {
                game_end();
            }
        }

        if (mouse_check_button_pressed(mb_left))
        {
            var mx = mouse_x;
            var my = mouse_y;
            var button_width = 250;
            var button_height = 90;
            var spacing = 30;
            var total_w = array_length(menu_labels) * button_width + (array_length(menu_labels) - 1) * spacing;
            var start_x = room_width * 0.5 - total_w * 0.5;
            var y = room_height * 0.55;

            for (var i = 0; i < array_length(menu_labels); i++)
            {
                var bx1 = start_x + i * (button_width + spacing);
                var by1 = y - button_height * 0.5;
                var bx2 = bx1 + button_width;
                var by2 = by1 + button_height;
                if (mx >= bx1 && mx <= bx2 && my >= by1 && my <= by2)
                {
                    menu_selected = i;
                    if (i == 0) room_goto(rm_nivel_1);
                    else if (i == 1) show_message("Modo historia no disponible todavía.");
                    else if (i == 2) show_message("Opciones aún no disponibles.");
                    else if (i == 3) game_end();
                    break;
                }
            }
        }
    }

    exit;
}
