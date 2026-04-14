// Llamas repartidas a los lados
	var separacion = 25;
	for (var i = -2; i <= 2; i++)
	{
	    instance_create_depth(x + (separacion * i), y, depth, obj_fuego);
	}
	instance_destroy();