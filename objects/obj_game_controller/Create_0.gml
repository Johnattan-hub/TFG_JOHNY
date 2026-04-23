global.dios_desbloqueado = false;
global.p1_personaje = 0; // 0 = original, 1 = recolor
global.cpu_personaje = 0; 


cuenta_atras = 3;
cuenta_timer = 60; // 60 frames = 1 segundo
cuenta_activa = true;
cuenta_texto = "3";

// Congelar al jugador y al enemigo
if (instance_exists(obj_player))
{
    obj_player.has_control = false;
    obj_player.hsp = 0;
}
if (instance_exists(obj_enemy))
{
    obj_enemy.has_control = false;
    obj_enemy.hsp = 0;
}