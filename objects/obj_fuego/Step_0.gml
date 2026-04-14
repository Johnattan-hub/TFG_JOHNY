// Sin física, ya está pegado al suelo desde el Create
	tiempo_quemadura--;

	var x1 = x - 30;
	var y1 = y - 10;
	var x2 = x + 30;
	var y2 = y + 5;

	var enemigo_tocado = collision_rectangle(x1, y1, x2, y2, obj_enemy, false, true);

	if (enemigo_tocado != noone && tiempo_quemadura <= 0)
	{
	    enemigo_tocado.hp -= 1;
	    enemigo_tocado.tiempo_rojo = 10;
	    tiempo_quemadura = 30;
	}