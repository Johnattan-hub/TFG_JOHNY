// Comprobamos si el enemigo ya está cerca del centro
if (instance_exists(mega_target))
{
    var dest_x = room_width / 2;
    var dest_y = room_height / 4;
    var dist = point_distance(mega_target.x, mega_target.y, dest_x, dest_y);

    if (dist > 10)
    {
        alarm[2] = 1; // Seguir esperando
    }
    else
    {
        // Ya llegó al centro: clavar en sitio y pasar a los cortes
        mega_target.x = dest_x;
        mega_target.y = dest_y;
        mega_fase = 2;
        alarm[3] = 30; // Pequeña pausa antes del primer corte
    }
}