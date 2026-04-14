// ============================================================
//  INPUTS
// ============================================================
var left  = global.izq;
var right = global.der;
var down  = global.abajo;

var key_punio     = keyboard_check_pressed(global.punio);
var key_patada    = keyboard_check_pressed(global.patada);
var key_proyectil = keyboard_check_pressed(global.proyectil);
var key_molotov   = keyboard_check_pressed(global.molotov);
var key_parry     = keyboard_check_pressed(global.parry);
var key_cargar    = keyboard_check(global.cargar);
var key_mega      = keyboard_check_pressed(global.mega);

if (has_control)
{
    key_left  = keyboard_check(left);
    key_right = keyboard_check(right);
    key_jump  = keyboard_check_pressed(global.salto);
}
else
{
    key_left  = 0;
    key_right = 0;
    key_jump  = 0;
}

// ============================================================
//  MUERTE DEL JUGADOR
// ============================================================
if (hp <= 0)
{
    room_goto(rm_menu);
}

// ============================================================
//  SPRINT
// ============================================================
if (keyboard_check_pressed(right))
{
    if (tiempo_toque_der > 0) corriendo = true;
    else tiempo_toque_der = 15;
}
if (keyboard_check_pressed(left))
{
    if (tiempo_toque_izq > 0) corriendo = true;
    else tiempo_toque_izq = 15;
}
if (!key_right && !key_left) corriendo = false;

// ============================================================
//  MOVIMIENTO
// ============================================================
var move = key_right - key_left;
hsp = move * walksp;

// ============================================================
//  AGACHARSE
// ============================================================
if (keyboard_check(down) && place_meeting(x, y + 1, obj_wall))
{
    if (!agachado)
    {
        agachado = true;
        image_yscale = 0.5;
    }
    hsp = 0;
}
else
{
    if (agachado && !place_meeting(x, y - 128, obj_wall))
    {
        agachado = false;
        image_yscale = 1;
    }
}

// ============================================================
//  SALTO
// ============================================================
if (key_jump && has_control)
{
    if (saltos_restantes == 2)
    {
        vsp = -12;
        saltos_restantes--;
    }
    else if (saltos_restantes == 1)
    {
        vsp = -8;
        instance_create_depth(x, y, depth + 1, obj_efecto_salto);
        saltos_restantes--;
    }
}

// ============================================================
//  PARRY
// ============================================================
if (key_parry && has_control)
    parry_activo = 15;

// ============================================================
//  STAMINA
// ============================================================
if (key_cargar && has_control)
{
    hsp = 0;
    if (stamina < stamina_max) stamina += 0.5;
}

// ============================================================
//  ATAQUES
// ============================================================
if (key_punio && has_control)
{
	sprite_index = spr_player_golpe; // Sprite de golpe
	atacando= true;
    alarm[8] = 10;                   // Restaurar en 10 frames
    var hb_w = 35, hb_h = 20;
    var cx = x + (50 * sign(image_xscale));
    var cy = y - 58;
    var enemigo = collision_rectangle(cx-hb_w/2, cy-hb_h/2, cx+hb_w/2, cy+hb_h/2, obj_enemy, false, true);
    if (enemigo != noone)
        with (enemigo) { hp -= 1; has_control = false; hsp = sign(other.image_xscale)*8; vsp = -4; image_blend = c_red; alarm[0] = 20; }
}

if (key_patada && has_control)
{
    var hb_w = 45, hb_h = 15;
    var cx = x + (55 * sign(image_xscale));
    var cy = y - 18;
    var enemigo = collision_rectangle(cx-hb_w/2, cy-hb_h/2, cx+hb_w/2, cy+hb_h/2, obj_enemy, false, true);
    if (enemigo != noone)
        with (enemigo) { hp -= 1; has_control = false; hsp = sign(other.image_xscale)*4; vsp = -8; image_blend = c_blue; alarm[0] = 20; }
}

if (key_proyectil && has_control)
{
    var bala = instance_create_depth(x + 30*sign(image_xscale), y-68, depth, obj_proyectil);
    bala.image_xscale = -image_xscale;
    bala.hspeed = 10 * sign(image_xscale);
}

if (key_molotov && has_control)
{
    var bomba = instance_create_depth(x, y-64, depth-1, obj_molotov);
    bomba.vspeed = -7;
    bomba.hspeed = 6 * image_xscale;
}

// ============================================================
//  MEGA GOLPE — MÁQUINA DE ESTADOS
// ============================================================

// ACTIVAR
if (key_mega && has_control && stamina >= stamina_max && mega_fase == 0)
{
    if (instance_exists(obj_enemy))
    {
		sprite_index = spr_guadana;  // Visual: se ve la guadaña
		ask_index = -1;              // Colisión: sin máscara, no choca con nada
        stamina = 0;
        mega_fase = 1;
        mega_timer = 0;
        mega_target = instance_nearest(x, y, obj_enemy);

        // Congelar ambos
        has_control = false;
        hsp = 0; vsp = 0;
        mega_target.has_control = false;
        mega_target.hsp = 0;
        mega_target.vsp = 0;
		
		
		mega_target.en_mega_ataque = true;
		sprite_index = spr_guadana;
    }
}

// FASE 1: Mover enemigo al centro-alto suavemente
if (mega_fase == 1 && instance_exists(mega_target))
{
    var dest_x = room_width / 2;
    var dest_y = room_height / 4;

    mega_target.x += (dest_x - mega_target.x) * 0.06;
    mega_target.y += (dest_y - mega_target.y) * 0.06;
    mega_target.hsp = 0;
    mega_target.vsp = 0;

    mega_target.image_blend = (current_time mod 120 < 60)
        ? make_color_rgb(255, 200, 50) : c_white;

    mega_timer++;

    var dist = point_distance(mega_target.x, mega_target.y, dest_x, dest_y);
    if (dist < 8 && mega_timer > 60)
    {
        mega_target.x = dest_x;
        mega_target.y = dest_y;
        mega_timer = 0;
        mega_fase = 2;
    }
}

// FASE 2: Jugador vuela hacia el enemigo desde abajo
if (mega_fase == 2 && instance_exists(mega_target))
{
    mega_timer++;

    x += (mega_target.x - x- 80) * 0.1;
    y += (mega_target.y - y) * 0.1; // Se queda DEBAJO del enemigo
    hsp = 0; vsp = 0;

    mega_target.image_blend = (mega_timer mod 20 < 10)
        ? c_white : make_color_rgb(200, 200, 255);

    if (mega_timer > 50)
    {
        mega_timer = 0;
        mega_fase = 3; // Primer golpe: izquierda a derecha
    }
}

// FASE 3: Primer golpe — jugador se mueve de izquierda a derecha
if (mega_fase == 3 && instance_exists(mega_target))
{
    mega_timer++;

    // Movimiento de izquierda a derecha barriendo
    var offset_x = lerp(-80, 80, mega_timer / 25);
    x = mega_target.x + offset_x;
    y = mega_target.y ;
    image_xscale = 1; // Mira a la derecha durante el barrido
    hsp = 0; vsp = 0;

    // A mitad del barrido lanza el slash
    if (mega_timer == 13)
    {
        var s = instance_create_depth(mega_target.x, mega_target.y, depth-1, obj_efecto_slash);
        s.angulo = 50;
        mega_target.hp -= 2;
        mega_target.image_blend = c_red;
    }

    if (mega_timer > 35)
    {
        mega_target.image_blend = c_white;
        mega_timer = 0;
        mega_fase = 4;
    }
}

// FASE 4: Segundo golpe — jugador se mueve de derecha a izquierda
if (mega_fase == 4 && instance_exists(mega_target))
{
    mega_timer++;

    // Movimiento de derecha a izquierda
    var offset_x = lerp(80, -80, mega_timer / 25);
    x = mega_target.x + offset_x;
    y = mega_target.y;
    image_xscale = -1; // Mira a la izquierda durante el barrido
    hsp = 0; vsp = 0;

    // A mitad del barrido lanza el slash
    if (mega_timer == 13)
    {
        var s = instance_create_depth(mega_target.x, mega_target.y, depth-1, obj_efecto_slash);
        s.angulo = 130;
        mega_target.hp -= 2;
        mega_target.image_blend = c_red;
    }

    if (mega_timer > 35)
    {
        mega_target.image_blend = c_white;
        mega_timer = 0;
        mega_fase = 5;
    }
}

// FASE 5: Tercer golpe — jugador baja de arriba a abajo
if (mega_fase == 5 && instance_exists(mega_target))
{
    mega_timer++;

    // Movimiento de arriba a abajo
    var offset_y = lerp(-120, 60, mega_timer / 25);
    x = mega_target.x;
    y = mega_target.y + offset_y;
    image_xscale = 1;
    hsp = 0; vsp = 0;

    // A mitad de la bajada lanza el slash
    if (mega_timer == 13)
    {
        var s = instance_create_depth(mega_target.x, mega_target.y, depth-1, obj_efecto_slash);
        s.angulo = 0;
        s.largo = 30;
        mega_target.hp -= 2;
        mega_target.image_blend = c_orange;
    }

    if (mega_timer > 35)
    {
        mega_timer = 0;
        mega_fase = 6; // Fase de pausa antes del empuje
    }
}

// FASE 6: Pausa final — jugador cae al suelo, enemigo flota
if (mega_fase == 6 && instance_exists(mega_target))
{
    mega_timer++;
	
	if (global.p1_personaje == 1)
            sprite_index = spr_caida;
        else
            sprite_index = spr_caida;

    // El jugador cae al suelo suavemente
    if (!place_meeting(x, y + 1, obj_wall))
        y += 6;

    // El enemigo sigue flotando en su sitio
    mega_target.hsp = 0;
    mega_target.vsp = 0;

    // Parpadeo del enemigo antes del empuje
    mega_target.image_blend = (mega_timer mod 15 < 7)
        ? c_red : c_white;

    if (mega_timer > 60) // 1 segundo flotando
    {
        // Empuje lateral aleatorio
        if (instance_exists(mega_target))
        {
            mega_target.en_mega_ataque = false;
            mega_target.has_control = false;
            mega_target.hsp = choose(-5, 5); // Dirección aleatoria
            mega_target.vsp = 0;             // Sin empuje vertical
            mega_target.alarm[0] = 50;
        }

        // Jugador recupera control
        mega_fase = 0;
        mega_target = noone;
        mega_timer = 0;
        has_control = true;
        mask_index = sprite_index;
        image_blend = color_base;
        saltos_restantes = 2;

        if (global.p1_personaje == 1)
            sprite_index = spr_player_idle_1;
        else
            sprite_index = spr_player_idle;
    }
}

// SEGURIDAD: si el enemigo muere durante el super ataque
if (mega_fase > 0 && !instance_exists(mega_target))
{
    mega_fase = 0;
    mega_target = noone;
    mega_timer = 0;
    has_control = true;
    mask_index = sprite_index;
    image_blend = color_base;
    saltos_restantes = 2;

    if (global.p1_personaje == 1)
        sprite_index = spr_player_idle_1;
    else
        sprite_index = spr_player_idle;
}

// ============================================================
//  ANIMACIÓN
// ============================================================
if (key_right) facing = 1;
if (key_left)  facing = -1;
image_xscale = facing;

// Solo cambiar sprite si no estamos atacando ni en mega ataque
if (!atacando && mega_fase == 0)
{
    if (hsp != 0) // Si se está moviendo
    {
        if (global.p1_personaje == 1)
            sprite_index = spr_player_walk_1;
        else
            sprite_index = spr_player_walk;
    }
    else // Si está parado
    {
        if (global.p1_personaje == 1)
            sprite_index = spr_player_idle_1;
        else
            sprite_index = spr_player_idle;
    }
}

// ============================================================
//  HEREDAR: física, colisiones, parry, llamas
// ============================================================
event_inherited();