if (escribiendo)
{
    timer_escritura++;
    if (timer_escritura >= velocidad_texto)
    {
        timer_escritura = 0;
        char_index++;
        texto_mostrado = string_copy(texto_actual, 1, char_index);
        if (char_index >= string_length(texto_actual))
        {
            escribiendo   = false;
            puede_avanzar = true;
        }
    }
}

parpadeo_timer++;
if (parpadeo_timer > 60) parpadeo_timer = 0;

if (keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left))
{
    if (escribiendo)
    {
        texto_mostrado = texto_actual;
        char_index     = string_length(texto_actual);
        escribiendo    = false;
        puede_avanzar  = true;
    }
    else if (puede_avanzar && !dialogo_terminado)
    {
        linea++;
        if (linea >= total_lineas)
        {
            dialogo_terminado = true;
            alarm[0] = 90;
        }
        else
        {
            texto_actual   = texto[linea];
            char_index     = 0;
            texto_mostrado = "";
            escribiendo    = true;
            puede_avanzar  = false;
        }
    }
}