vsp = vsp + grv;

// --- PERSEGUIR AL JUGADOR ---
// Si el jugador existe, calculamos la dirección

// --- SISTEMA DE MUERTE ---
if (hp <= 0) {
    instance_destroy(); // Si su vida llega a 0, desaparece
}

// --- ATURDIMIENTO DEL ENEMIGO ---
if (tiempo_aturdido > 0) 
{
    tiempo_aturdido = tiempo_aturdido - 1;
    hsp = 0; // No se puede mover
    image_blend = c_gray; // Se pone gris para que sepas que está aturdido
    
    // Salimos del código aquí para que no intente perseguirte ni atacarte
    exit; 
}
else 
{
    image_blend = c_white; // Vuelve a su color normal cuando se pasa el efecto
}
// ---------------------------------

// A partir de aquí sigue tu código normal: if (has_control == true)...

// --- PERSEGUIR Y ATACAR ---
if (has_control == true) 
{
    if (instance_exists(obj_player)) 
    {
        // 1. CONFIGURACIÓN (¡Tienen que ser tus números!)
        var ancho_hitbox = 35;       
        var alto_hitbox = 30;        
        var offset_torso = 70;       // Tu ajuste para el pecho
        var distancia_adelante = 75; // Tu ajuste para el alcance
        
        var dir = sign(obj_player.x - x);
        if (dir == 0) dir = 1; 
        
        // 2. CÁLCULO DE LA HITBOX REAL (La que hace daño)
        var x_centro = x + (distancia_adelante * dir);
        var y_centro = y + offset_torso;
        
        var x1 = x_centro - (ancho_hitbox / 2);
        var y1 = y_centro - (alto_hitbox / 2);
        var x2 = x_centro + (ancho_hitbox / 2);
        var y2 = y_centro + (alto_hitbox / 2);
        
        // 3. COMPROBAR COLISIÓN CON EL RECTÁNGULO
        var jugador_en_rango = collision_rectangle(x1, y1, x2, y2, obj_player, false, true);
        
        // 4. SI ESTÁS FUERA DE LA CAJA -> PERSEGUIR
        if (jugador_en_rango == noone) 
        {
            hsp = dir * walksp;
            image_xscale = dir; 
        }
        // 5. SI LLEGA A TOCARTE Y TIENE EL GOLPE LISTO -> ¡ATACA!
        else if (puede_atacar == true)
        {
            hsp = 0;            
            image_xscale = dir; 
            puede_atacar = false; 
            alarm[1] = 90;      
            mostrando_ataque = 15; 
            
            // --- ¡NUEVO! COMPROBAR PARRY ---
            if (obj_player.parry_activo > 0) 
            {
                // ¡EL JUGADOR HIZO PARRY! 
                tiempo_aturdido = 120; // Lo congelamos 2 segundos (120 frames)
                hsp = -dir * 3;        // Lo empujamos un poquito hacia atrás por el rechace
            }
            else 
            {
                // ¡GOLPE NORMAL! (El jugador no hizo parry)
                with (obj_player)
                {
                    if (has_control == true)
                    {
                        hp = hp - 1;
                        has_control = false;
                        hsp = sign(x - other.x) * 10; 
                        vsp = -5;
                        image_blend = c_red;
                        alarm[0] = 30; 
                    }
                }
            }
        }
		
		
        // 6. SI ESTÁS DENTRO PERO RECARGANDO -> ESPERAR
        else 
        {
            hsp = 0; 
        }
    }
}

// --- COLISIONES (Igual que el jugador) ---
// Horizontal
if (place_meeting(x + hsp, y, obj_wall)) {
    while (!place_meeting(x + sign(hsp), y, obj_wall)) {
        x = x + sign(hsp);
    }
    hsp = 0;
}
x = x + hsp;

// Vertical
if (place_meeting(x, y + vsp, obj_wall)) {
    while (!place_meeting(x, y + sign(vsp), obj_wall)) {
        y = y + sign(vsp);
    }
    vsp = 0;
}
y = y + vsp;


// Ir apagando la hitbox visual del ataque
if (mostrando_ataque > 0) {
    mostrando_ataque = mostrando_ataque - 1;
}