if (!variable_global_exists("p1_personaje"))
    global.p1_personaje = 0;
if (!variable_global_exists("cpu_personaje"))
    global.cpu_personaje = 0;

event_inherited(); // Hereda todo de obj_fighter_base

// Sobreescribir lo que sea distinto al base
hp = 15;
hp_max = 15;
velocidad_normal = 4;
velocidad_rapida = 8;



// Aplicar recolor si el jugador eligió el segundo personaje
if (global.p1_personaje == 1)
{
    color_base = c_white;
    sprite_index = spr_player_idle_1;
}
else
{
    color_base = c_white;
    sprite_index = spr_player_idle;
}

image_blend = color_base;

atacando = false;



mega_fase = 0;        // En qué fase del super ataque estamos
mega_target = noone;  // A quién estamos atacando
mega_timer = 0;