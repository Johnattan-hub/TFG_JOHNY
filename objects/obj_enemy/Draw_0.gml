event_inherited();

if (mostrando_ataque > 0)
{
    draw_set_alpha(0.4);

    switch (tipo_ataque_actual)
    {
        case "punio":
            var cx = x + (75 * image_xscale), cy = y - 58;
            draw_set_color(c_yellow);
            draw_rectangle(cx-17, cy-10, cx+17, cy+10, false);
            break;

        case "patada":
            cx = x + (90 * image_xscale); cy = y - 18;
            draw_set_color(c_orange);
            draw_rectangle(cx-22, cy-7, cx+22, cy+7, false);
            break;

        // El proyectil no tiene hitbox visual, no dibujamos nada
        case "proyectil": break;
    }

    draw_set_alpha(1);
    draw_set_color(c_white);
}