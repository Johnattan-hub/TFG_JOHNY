// ============================================================
//  FÍSICA: GRAVEDAD
// ============================================================

if (!variable_instance_exists(id, "en_mega_ataque") || !en_mega_ataque)
    vsp += grv;

// ============================================================
//  SPRINT
// ============================================================
if (tiempo_toque_der > 0) tiempo_toque_der--;
if (tiempo_toque_izq > 0) tiempo_toque_izq--;

walksp = corriendo ? velocidad_rapida : velocidad_normal;

// Recargar saltos al tocar el suelo
if (place_meeting(x, y + 1, obj_wall))
    saltos_restantes = 2;
// ============================================================
//  COLISIONES
// ============================================================

// ============================================================
//  COLISIÓN ENTRE PERSONAJES (empuje por distancia)
//  Solo activo si ninguno está en mega ataque
// ============================================================
var yo_en_mega = (variable_instance_exists(id, "mega_fase") && mega_fase > 0)
              || (variable_instance_exists(id, "en_mega_ataque") && en_mega_ataque);

if (!yo_en_mega)
{
    with (obj_fighter_base)
    {
        // No procesamos contra nosotros mismos
        if (id == other.id) continue;

        var otro_en_mega = (variable_instance_exists(id, "mega_fase") && mega_fase > 0)
                        || (variable_instance_exists(id, "en_mega_ataque") && en_mega_ataque);
        if (otro_en_mega) continue;

        // Distancia mínima entre personajes (ancho aproximado del sprite)
        var dist_min = 40;
        var dist = point_distance(x, y, other.x, other.y);

        if (dist < dist_min && dist > 0)
        {
            // Empujar en dirección contraria horizontalmente
            var dir_empuje = sign(other.x - x);
            if (dir_empuje == 0) dir_empuje = 1;

            other.x += dir_empuje * 2;
            x -= dir_empuje * 2;
        }
    }
}

x += hsp;

if (place_meeting(x, y + vsp, obj_wall))
{
    while (!place_meeting(x, y + sign(vsp), obj_wall))
        y += sign(vsp);
    vsp = 0;
}
y += vsp;

// ============================================================
//  PARRY
// ============================================================
if (parry_activo > 0)
{
    parry_activo--;
    image_blend = c_aqua;
}
else if (has_control)
{
    image_blend = color_base; // En vez de c_white
}

// ============================================================
//  LLAMAS (efecto molotov)
// ============================================================
if (en_llamas > 0)
{
    en_llamas--;
    image_blend = choose(c_red, c_orange, c_yellow);
    if (en_llamas mod 30 == 0)
        hp -= 1;
}