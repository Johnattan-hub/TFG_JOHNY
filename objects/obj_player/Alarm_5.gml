if (instance_exists(mega_target))
{
    // Jugador centrado para el golpe final
    x = mega_target.x;

    // Tercer slash: horizontal, el más grande
    var s = instance_create_depth(mega_target.x, mega_target.y, depth-1, obj_efecto_slash);
    s.angulo = 0;
    s.largo = 30; // Empieza más grande
    s.tiempo_max = 45;
    s.tiempo_vida = 45;

    mega_target.hp -= 2;
    mega_target.image_blend = c_orange;

    // Empuje final moderado
    mega_target.hsp = sign(mega_target.x - x) * 4;
    mega_target.vsp = -6;
    mega_target.alarm[0] = 50;
}

// Devolver al jugador a su sitio
alarm[7] = 10;