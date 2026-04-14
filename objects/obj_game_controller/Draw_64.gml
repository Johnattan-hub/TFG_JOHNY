if (cuenta_activa && cuenta_texto != "")
{
    var gw = display_get_gui_width();
    var gh = display_get_gui_height();
    
    draw_set_font(fnt_menu);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    // Sombra
    draw_set_color(c_black);
    draw_text(gw/2 + 3, gh/2 + 3, cuenta_texto);
    
    // Color según el número
    if (cuenta_texto == "3") draw_set_color(make_color_rgb(212, 74, 74));    // Rojo
    else if (cuenta_texto == "2") draw_set_color(make_color_rgb(212, 168, 67)); // Amarillo
    else if (cuenta_texto == "1") draw_set_color(make_color_rgb(74, 212, 74));  // Verde
    else draw_set_color(make_color_rgb(255, 255, 255)); // Blanco para FIGHT!
    
    draw_text(gw/2, gh/2, cuenta_texto);
    
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}