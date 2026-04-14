if (!variable_global_exists("p1_personaje"))
    global.p1_personaje = 0;
if (!variable_global_exists("cpu_personaje"))
    global.cpu_personaje = 0;

event_inherited(); // Hereda todo de obj_fighter_base

// Sobreescribir lo específico del enemigo
hp = 50
hp_max = 50;
walksp = 3;
velocidad_normal = 3;

puede_atacar = true;
mostrando_ataque = 0;
tiempo_aturdido = 0;
tiempo_rojo = 0;


tipo_ataque_actual = "ninguno";



// Aplicar recolor si la CPU eligió el segundo personaje
if (global.cpu_personaje == 1)
    color_base = make_color_rgb(220, 80, 80); // Rojo
else
    color_base = c_white;

image_blend = color_base;

en_mega_ataque = false;