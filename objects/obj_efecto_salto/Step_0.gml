// El círculo crece y se desvanece cada frame
	radio += 1.5;
	tiempo_vida--;

	if (tiempo_vida <= 0)
	{
	    instance_destroy();
	    exit;
	}