// Solo inicializamos los controles si no existen todavía
// Así al volver del menú de opciones no se sobreescriben
if (!variable_global_exists("controles_iniciados"))
{
    global.izq       = vk_left;
    global.der       = vk_right;
    global.arriba    = vk_up;
    global.abajo     = vk_down;
    global.salto     = vk_space;
    global.punio     = ord("X");
    global.patada    = ord("Z");
    global.proyectil = ord("C");
    global.molotov   = ord("D");
    global.parry     = ord("S");
    global.cargar    = ord("A");
    global.mega      = ord("F");
    global.preset_activo = 0;

    global.controles_iniciados = true; // Marcamos que ya se iniciaron
}