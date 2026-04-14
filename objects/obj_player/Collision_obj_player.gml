	if (has_control)
	{
	    hp -= 1;
	    has_control = false;

	    var dir_hit = sign(x - other.x);
	    if (dir_hit == 0) dir_hit = 1;

	    hsp = dir_hit * 10;
	    vsp = -5;
	    image_blend = c_red;
	    alarm[0] = 30;
	}