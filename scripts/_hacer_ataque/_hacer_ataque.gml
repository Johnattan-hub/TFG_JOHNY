function _hacer_ataque(tipo, dir){
	puede_atacar = false;
    mostrando_ataque = 15;
	tipo_ataque_actual = tipo;

    // Recarga distinta según el ataque
    switch (tipo)
    {
        case "punio":    alarm[1] = 80;  break; // 1.3 segundos
        case "patada":   alarm[1] = 100; break; // 1.6 segundos
        case "proyectil": alarm[1] = 120; break; // 2 segundos
    }

    if (tipo == "proyectil")
    {
        // Lanzar proyectil desde el pecho
        var bala = instance_create_depth(x + 30*dir, y-58, depth, obj_proyectil);
        bala.image_xscale = -dir;
        bala.hspeed = 7 * dir; // Más lento que el del jugador
		bala.es_del_enemigo = true; // NUEVO
        exit;
    }

    // Para ataques de contacto, comprobar parry primero
    if (obj_player.parry_activo > 0)
    {
        tiempo_aturdido = 120;
        hsp = -dir * 3;
        exit;
    }

    // Aplicar el golpe
    with (obj_player)
    {
        if (!has_control) exit; // Ya está en knockback

        switch (tipo)
        {
            case "punio":
                hp -= 1;
                hsp = sign(x - other.x) * 10;
                vsp = -5;
                image_blend = c_red;
                break;
            case "patada":
                hp -= 1;
                hsp = sign(x - other.x) * 6;
                vsp = -9; // La patada lanza más alto
                image_blend = c_blue;
                break;
        }
        has_control = false;
        alarm[0] = 30;
    }
}