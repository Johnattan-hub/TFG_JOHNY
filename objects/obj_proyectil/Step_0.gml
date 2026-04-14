// ============================================================
//  MOVIMIENTO
// ============================================================
	x += hsp;

// ============================================================
//  TIEMPO DE VIDA
//  El proyectil desaparece solo si no golpea a nadie
// ============================================================
	tiempo_vida--;
	if (tiempo_vida <= 0)
	{
	    instance_destroy();
	    exit; // Evitamos que el resto del Step se ejecute tras destruirse
	}

// ============================================================
//  DETECCIÓN DE IMPACTO
// ============================================================
var x1 = x - 10, y1 = y - 5;
var x2 = x + 10, y2 = y + 5;

if (es_del_enemigo)
{
    // Proyectil del enemigo: daña al jugador
    var objetivo = collision_rectangle(x1, y1, x2, y2, obj_player, false, true);
    if (objetivo != noone)
    {
        with (objetivo)
        {
            if (has_control)
            {
                hp -= 1;
                has_control = false;
                hsp = sign(x - other.x) * 6;
                vsp = -3;
                image_blend = c_lime;
                alarm[0] = 20;
            }
        }
        instance_destroy();
    }
}
else
{
    // Proyectil del jugador: daña al enemigo (igual que antes)
    var objetivo = collision_rectangle(x1, y1, x2, y2, obj_enemy, false, true);
    if (objetivo != noone)
    {
        with (objetivo)
        {
            hp -= 1;
            has_control = false;
            hsp = sign(other.hsp) * 6;
            vsp = -3;
            image_blend = c_lime;
            alarm[0] = 20;
        }
        instance_destroy();
    }
}