// ============================================================
//  MUERTE
// ============================================================
if (hp <= 0) { instance_destroy(); exit; }

// ============================================================
//  ATURDIMIENTO
// ============================================================
if (tiempo_aturdido > 0)
{
    tiempo_aturdido--;
    hsp = 0;
    image_blend = c_gray;
    event_inherited();
    exit;
}

// ============================================================
//  ESQUIVAR PROYECTILES
//  Si hay un proyectil cerca y volando hacia el enemigo, salta
// ============================================================
if (instance_exists(obj_proyectil))
{
    var proy = instance_nearest(x, y, obj_proyectil);
    var dist_proy = distance_to_object(proy);
    var viene_hacia_mi = (sign(proy.hspeed) != sign(proy.x - x));

    // Si el proyectil está a menos de 120px y viene hacia el enemigo
	if (dist_proy < 120 && viene_hacia_mi && place_meeting(x, y + 1, obj_wall))
	{
	    if (irandom(1) == 0)
	    {
	        vsp = -12; // Mismo que el jugador
	        saltos_restantes--;
	    }
	}
}

// ============================================================
//  IA PRINCIPAL
// ============================================================
if (has_control && instance_exists(obj_player))
{
    var dir = sign(obj_player.x - x);
    if (dir == 0) dir = 1;
    image_xscale = dir;

    var dist = distance_to_object(obj_player);

    // --- HITBOXES DE CADA ATAQUE ---
    // Puñetazo (alcance corto, altura pecho)
    var punio_cx = x + (75 * dir);
    var punio_cy = y - 58;
    var en_rango_punio = collision_rectangle(
        punio_cx-17, punio_cy-10, punio_cx+17, punio_cy+10,
        obj_player, false, true);

    // Patada (alcance medio, altura pies)
    var patada_cx = x + (90 * dir);
    var patada_cy = y - 18;
    var en_rango_patada = collision_rectangle(
        patada_cx-22, patada_cy-7, patada_cx+22, patada_cy+7,
        obj_player, false, true);

    // Distancia para lanzar proyectil (lejos)
    var en_rango_proyectil = (dist > 150 && dist < 350);

    // --- DECIDIR ACCIÓN ---
    if (puede_atacar)
    {
        // CASO 1: Jugador en rango de puñetazo
        if (en_rango_punio != noone)
        {
            hsp = 0;
            _hacer_ataque("punio", dir);
        }
        // CASO 2: Jugador en rango de patada
        else if (en_rango_patada != noone)
        {
            hsp = 0;
            _hacer_ataque("patada", dir);
        }
        // CASO 3: Jugador lejos, lanzar proyectil (40% de probabilidad)
        else if (en_rango_proyectil && irandom(99) < 40)
        {
            hsp = 0;
            _hacer_ataque("proyectil", dir);
        }
        // CASO 4: Perseguir al jugador
        else
        {
            hsp = dir * walksp;
        }
    }
    else
    {
        // Si el golpe se está recargando, seguir persiguiendo
        // pero más despacio (no se queda parado)
        if (en_rango_punio == noone && en_rango_patada == noone)
            hsp = dir * (walksp * 0.5);
        else
            hsp = 0;
    }
}

// ============================================================
//  TEMPORIZADORES VISUALES
// ============================================================
if (mostrando_ataque > 0) mostrando_ataque--;
if (tiempo_rojo > 0) { tiempo_rojo--; image_blend = c_red; }

// ============================================================
//  HEREDAR: física, colisiones, parry, llamas
// ============================================================
event_inherited();


// ============================================================
//  SALTAR EL FUEGO DEL SUELO
//  Si hay fuego cerca en el suelo, saltar para evitarlo
// ============================================================
if (instance_exists(obj_fuego))
{
    var fuego = instance_nearest(x, y, obj_fuego);
    var dist_fuego = abs(fuego.x - x);
    var mismo_nivel = (abs(fuego.y - y) < 32); // El fuego está en el mismo suelo

    if (dist_fuego < 80 && mismo_nivel && place_meeting(x, y + 1, obj_wall))
    {
        // Saltar si el fuego está en la dirección que vamos
        var fuego_delante = (sign(fuego.x - x) == sign(hsp) || hsp == 0);

        if (fuego_delante && saltos_restantes > 0) // NUEVO: comprueba saltos disponibles
	    {
	        if (saltos_restantes == 2)
	            vsp = -12;
	        else if (saltos_restantes == 1)
	            vsp = -10;

	        saltos_restantes--;
	    }
    }
}

// ============================================================
//  TEMPORIZADORES VISUALES (orden de prioridad)
// ============================================================
if (mostrando_ataque > 0) mostrando_ataque--;

// Las llamas tienen prioridad sobre todo lo demás visualmente
if (en_llamas > 0)
{
    image_blend = choose(c_red, c_orange, c_yellow);
    
    // Sacudida horizontal para que se note el dolor
    if (en_llamas mod 6 == 0)
        x += choose(-2, 2);
}
else if (tiempo_rojo > 0)
{
    tiempo_rojo--;
    image_blend = c_red;
}
else if (tiempo_aturdido == 0 && has_control)
{
    image_blend = color_base;
}