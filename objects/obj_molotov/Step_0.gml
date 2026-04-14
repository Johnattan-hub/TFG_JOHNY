	var x1 = x - 10;
	var y1 = y - 10;
	var x2 = x + 10;
	var y2 = y + 10;

// Enemigo PRIMERO
	var enemigo = collision_rectangle(x1, y1, x2, y2, obj_enemy, false, true);

	if (enemigo != noone)
	{
	    with (enemigo)
	    {
	        hp -= 3;
	        tiempo_aturdido = 30;  // Aturdido medio segundo
	        en_llamas = 240;       // En llamas 2 segundos
	        hsp = 0;
	        vsp = -2;
	    }
	    instance_destroy();
	    exit;
	}

// Suelo DESPUÉS
	if (collision_rectangle(x1, y1, x2, y2, obj_wall, false, true) != noone)
	{
	    instance_create_depth(x - 10, y, depth, obj_fuego);
	    instance_create_depth(x + 10, y, depth, obj_fuego);
	    instance_destroy();
	    exit;
	}