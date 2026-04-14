if (instance_exists(mega_target))
{
    // Jugador se mueve ligeramente al lado contrario para el segundo golpe
    x = mega_target.x + 20;

    var s = instance_create_depth(mega_target.x, mega_target.y, depth-1, obj_efecto_slash);
    s.angulo = 130;
    s.offset_x = 15;

    mega_target.hp -= 2;
    mega_target.image_blend = c_red;
    alarm[5] = 8;
    alarm[6] = 40;
}