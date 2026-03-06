draw_self();

if (keyboard_check(ord("X"))) 
{
    // ¡LOS MISMOS NÚMEROS QUE EN EL STEP!
    var ancho_hitbox = 35;  
    var alto_hitbox = 20;   
    var offset_torso = 70; 
    var distancia_adelante = 75; 

    // CALCULAMOS EL CENTRO
    var x_centro = x + (distancia_adelante * sign(image_xscale));
    var y_centro = y + offset_torso;

    // CALCULAMOS LAS ESQUINAS
    var x1 = x_centro - (ancho_hitbox / 2);
    var y1 = y_centro - (alto_hitbox / 2);
    var x2 = x_centro + (ancho_hitbox / 2);
    var y2 = y_centro + (alto_hitbox / 2);
    
    // DIBUJAR LA CAJITA
    draw_set_color(c_red);
    draw_set_alpha(0.5); 
    
    draw_rectangle(x1, y1, x2, y2, false);
    
    draw_set_alpha(1);
    draw_set_color(c_white);
}


// --- DIBUJAR LA PATADA (Mantén pulsada la Z para verla) ---
if (keyboard_check(ord("Z"))) 
{
    // ¡Los mismos números que en el Step de la patada!
    var ancho_hitbox = 45;  
    var alto_hitbox = 15;   
    var offset_y = 120; 
    var distancia_adelante = 55; 

    var x_centro = x + (distancia_adelante * sign(image_xscale));
    var y_centro = y + offset_y;

    var x1 = x_centro - (ancho_hitbox / 2);
    var y1 = y_centro - (alto_hitbox / 2);
    var x2 = x_centro + (ancho_hitbox / 2);
    var y2 = y_centro + (alto_hitbox / 2);
    
    // DIBUJAR LA CAJITA EN AZUL
    draw_set_color(c_blue);
    draw_set_alpha(0.5); 
    draw_rectangle(x1, y1, x2, y2, false);
    
    draw_set_alpha(1);
    draw_set_color(c_white);
}


// --- 1. DIBUJAR LA BARRA DE STAMINA ---
var barra_ancho = 50;
var barra_alto = 6;
var barra_x = x - (barra_ancho / 2);
var barra_y = y - 20; // Como tu origen está arriba, 'y - 20' flotará encima de su cabeza

// Dibujar el fondo oscuro de la barra
draw_set_color(c_dkgray);
draw_rectangle(barra_x, barra_y, barra_x + barra_ancho, barra_y + barra_alto, false);

// Dibujar el relleno amarillo (crece según tu stamina)
if (stamina > 0) 
{
    draw_set_color(c_yellow);
    var ancho_relleno = (stamina / stamina_max) * barra_ancho;
    draw_rectangle(barra_x, barra_y, barra_x + ancho_relleno, barra_y + barra_alto, false);
}
draw_set_color(c_white);


// --- DIBUJAR LA MEGA HITBOX DE LA 'F' ---
if (keyboard_check(ord("F"))) 
{
    var ancho_hitbox = 100; // Gigante
    var alto_hitbox = 80;   
    
    // He ajustado offset_y = 60 para que baje desde la cabeza hasta las manos
    var offset_y = 60; 
    var distancia_adelante = 80; 

    // Aquí calculamos las coordenadas reales
    var x_centro = x + (distancia_adelante * sign(image_xscale));
    var y_centro = y + offset_y; // <--- ¡Ajustado aquí!

    var x1 = x_centro - (ancho_hitbox / 2);
    var y1 = y_centro - (alto_hitbox / 2);
    var x2 = x_centro + (ancho_hitbox / 2);
    var y2 = y_centro + (alto_hitbox / 2);
    
    // Lo pintamos Naranja semitransparente
    draw_set_color(c_orange);
    draw_set_alpha(0.5); 
    draw_rectangle(x1, y1, x2, y2, false);
    
    // Restaurar
    draw_set_alpha(1);
    draw_set_color(c_white);
}

/// --- NUEVO AURA DE ENERGÍA TRIANGULAR (MANTENER TECLA A) ---
if (keyboard_check(ord("A")) && stamina < stamina_max && has_control == true) 
{
    // 1. ALTURA AL CENTRO DEL CUERPO (Cambiado de 120 a 60)
    var centro_y = y + 60; 
    
    // El ajuste a la derecha que hicimos antes
    var centro_x = x + 20; 
    
    var radio_base = 60 + (sin(current_time / 50) * 10);
    
    draw_set_color(c_yellow);
    draw_set_alpha(0.3); 
    
    // 2. MÁS TRIÁNGULOS (Ahora son 8 en lugar de 6)
    var cantidad_triangulos = 8;
    var separacion_grados = 360 / cantidad_triangulos; // Esto da 45 grados
    
    for (var i = 0; i < cantidad_triangulos; i++) 
    {
        // Usamos la nueva separación de grados
        var angulo = (i * separacion_grados) + (current_time / 10); 
        
        var tri_x = centro_x + lengthdir_x(radio_base, angulo);
        
        // Usamos la nueva altura 'centro_y'
        var tri_y = centro_y + lengthdir_y(radio_base, angulo); 
        
        // 3. TRIÁNGULOS MÁS GRANDES (Cambiado el 20 por un 35)
        var tri_tamano = 35 + (sin((current_time + (i * 100)) / 50) * 5);
        
        draw_triangle(
            tri_x + lengthdir_x(tri_tamano, angulo), tri_y + lengthdir_y(tri_tamano, angulo),
            tri_x + lengthdir_x(tri_tamano/2, angulo + 90), tri_y + lengthdir_y(tri_tamano/2, angulo + 90),
            tri_x + lengthdir_x(tri_tamano/2, angulo - 90), tri_y + lengthdir_y(tri_tamano/2, angulo - 90),
            false
        );
    }
    
    draw_set_alpha(1);
    draw_set_color(c_white);
}