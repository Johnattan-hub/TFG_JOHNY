draw_self();

if (mostrando_ataque > 0)
{
    // ¡LOS MISMOS NÚMEROS QUE EN EL STEP!
    var ancho_hitbox = 35;
    var alto_hitbox = 30;
    var offset_torso = 70;       // Tu ajuste
    var distancia_adelante = 75; // Tu ajuste
    
    // Aquí usamos image_xscale porque en el Draw no calculamos 'dir'
    var x_centro = x + (distancia_adelante * image_xscale);
    var y_centro = y + offset_torso;
    
    var x1 = x_centro - (ancho_hitbox / 2);
    var y1 = y_centro - (alto_hitbox / 2);
    var x2 = x_centro + (ancho_hitbox / 2);
    var y2 = y_centro + (alto_hitbox / 2);
    
    draw_set_color(c_yellow);
    draw_set_alpha(0.4); 
    draw_rectangle(x1, y1, x2, y2, false);
    
    draw_set_alpha(1);
    draw_set_color(c_white);
}