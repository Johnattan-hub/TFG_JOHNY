if (instance_exists(mega_target))
{
    // Mover al jugador ENCIMA del enemigo
    x = mega_target.x;
    y = mega_target.y - 80; // Justo encima
    image_xscale = 1;

    // Primer slash: diagonal izquierda
    var s = instance_create_depth(mega_target.x, mega_target.y, depth-1, obj_efecto_slash);
    s.angulo = 50;
    s.offset_x = -15;

    mega_target.hp -= 2;
    mega_target.image_blend = c_red;
    alarm[5] = 8;
    alarm[4] = 40;
}