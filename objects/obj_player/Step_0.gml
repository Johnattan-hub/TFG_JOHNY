// 1. Obtener entradas del teclado
if (has_control) 
{
    key_left = keyboard_check(vk_left);
    key_right = keyboard_check(vk_right);
    key_jump = keyboard_check_pressed(vk_up);
} 
else 
{
    // Si no tengo control, es como si no pulsara nada
    key_left = 0;
    key_right = 0;
    key_jump = 0;
}

// Añade esta variable junto con tus otras teclas (arriba del todo del Step)
var key_attack = keyboard_check_pressed(ord("X")); // Usaremos la letra X para pegar


// --- SISTEMA DE ATAQUE DEL JUGADOR ---
if (key_attack && has_control == true) 
{
    // 1. CONFIGURACIÓN DEL "PUÑO"
    var ancho_hitbox = 35;       // Más estrecho
    var alto_hitbox = 20;        // Más bajito (es un cuadradito pequeño)
    var offset_torso = 70;      // Sube la caja a la mitad del cuerpo (pecho)
    var distancia_adelante = 75; // Empuja la caja hacia adelante, separándola del jugador

    // 2. CALCULAR EL CENTRO DEL GOLPE
    // Movemos el centro hacia adelante dependiendo de a dónde mires
    var x_centro = x + (distancia_adelante * sign(image_xscale)); 
    var y_centro = y + offset_torso;

    // 3. CREAR LAS ESQUINAS DEL RECTÁNGULO
    var x1 = x_centro - (ancho_hitbox / 2);
    var y1 = y_centro - (alto_hitbox / 2);
    var x2 = x_centro + (ancho_hitbox / 2);
    var y2 = y_centro + (alto_hitbox / 2);

    // 4. BUSCAR AL ENEMIGO
    var enemigo = collision_rectangle(x1, y1, x2, y2, obj_enemy, false, true);
    
    if (enemigo != noone) 
    {
        with (enemigo) 
        {
            hp = hp - 1;         
            has_control = false; 
            hsp = sign(other.image_xscale) * 8; 
            vsp = -4; 
            image_blend = c_red; 
            alarm[0] = 20;       
        }
    }
}
// --- NUEVO ATAQUE: PATADA BAJA (TECLA Z) ---
// Usamos _pressed para que tengas que pulsar la tecla cada vez que pateas
if (keyboard_check_pressed(ord("Z")) && has_control == true) 
{
    // 1. CONFIGURACIÓN DE LA PATADA
    var ancho_hitbox = 45;       // Un poco más larga que el puño
    var alto_hitbox = 15;        // Muy finita (es un pie)
    var offset_y = 120;          
    var distancia_adelante = 55; // Qué tan lejos llega la pierna

    // 2. CALCULAR EL CENTRO DEL GOLPE
    var x_centro = x + (distancia_adelante * sign(image_xscale)); 
    var y_centro = y + offset_y;

    // 3. CREAR LAS ESQUINAS
    var x1 = x_centro - (ancho_hitbox / 2);
    var y1 = y_centro - (alto_hitbox / 2);
    var x2 = x_centro + (ancho_hitbox / 2);
    var y2 = y_centro + (alto_hitbox / 2);

    // 4. BUSCAR AL ENEMIGO
    var enemigo = collision_rectangle(x1, y1, x2, y2, obj_enemy, false, true);
    
    if (enemigo != noone) 
    {
        with (enemigo) 
        {
            hp = hp - 1;         
            has_control = false; 
            
            // EFECTO DE LA PATADA: Menos empuje hacia atrás, ¡pero lo levanta más!
            hsp = sign(other.image_xscale) * 4; 
            vsp = -8; // Un salto más alto (antes era -4)
            
            image_blend = c_blue; // Se pone azul al recibir la patada para distinguirlo
            alarm[0] = 20;       
        }
    }
}
// --- NUEVO ATAQUE: PROYECTIL (TECLA C) ---
if (keyboard_check_pressed(ord("C")) && has_control == true) 
{
    // A qué altura de tu cuerpo quieres que salga el disparo
    // Como tu origen está en la cabeza, usa un número positivo como 50 o 60 (el pecho/manos)
    var altura_disparo = 60; 
    
    // Distancia hacia adelante para que no nazca dentro de tu propio cuerpo
    var distancia_adelante = 30 * sign(image_xscale);
    
    var x_salida = x + distancia_adelante;
    var y_salida = y + altura_disparo;
    
    // Creamos el proyectil en esa posición
    var bala = instance_create_depth(x_salida, y_salida, depth, obj_proyectil);
    
    // Le decimos al proyectil que viaje a velocidad 12, hacia donde estemos mirando
    bala.hsp = 12 * sign(image_xscale); 
}
// --- MECÁNICA DE PARRY (TECLA S) ---

// Reducir el tiempo del parry si está activo
if (parry_activo > 0) 
{
    parry_activo = parry_activo - 1;
    image_blend = c_aqua; // Todo tu personaje se vuelve color cian/celeste
}
else
{
    // Solo devolvemos el color a la normalidad si NO estamos recibiendo daño 
    // (para no sobreescribir el color rojo de cuando te pegan)
    if (has_control == true) 
    {
        image_blend = c_white; 
    }
}

// Activar el parry al pulsar S (dura 15 fotogramas)
if (keyboard_check_pressed(ord("S")) && has_control == true) 
{
    parry_activo = 15; 
}


// --- RECARGAR STAMINA (MANTENER TECLA A) ---
if (keyboard_check(ord("A")) && has_control == true) 
{
    hsp = 0; // El personaje se frena en seco para concentrar energía
    
    if (stamina < stamina_max) 
    {
        stamina = stamina + 0.5; // Se llena en menos de 1 segundo
    }
}

// --- ATAQUE PODEROSO (TECLA F) ---
if (keyboard_check_pressed(ord("F")) && has_control == true) 
{
    // Solo te deja hacerlo si la stamina está al 100%
    if (stamina >= stamina_max) 
    {
        stamina = 0; // Gasta toda la energía de golpe
        
        // Configuramos una Hitbox GIGANTE
        var ancho_hitbox = 100; 
        var alto_hitbox = 80;   
        var offset_y = 30; // Altura del pecho (tus números)
        var distancia_adelante = 80; 

        var x_centro = x + (distancia_adelante * sign(image_xscale)); 
        var y_centro = y + offset_y;

        var x1 = x_centro - (ancho_hitbox / 2);
        var y1 = y_centro - (alto_hitbox / 2);
        var x2 = x_centro + (ancho_hitbox / 2);
        var y2 = y_centro + (alto_hitbox / 2);

        var enemigo = collision_rectangle(x1, y1, x2, y2, obj_enemy, false, true);
        
        if (enemigo != noone) 
        {
            with (enemigo) 
            {
                hp = hp - 3; // ¡Quita 3 puntos de vida de un solo golpe!
                has_control = false; 
                
                // Super empuje hacia atrás y un poco hacia arriba
                hsp = sign(other.image_xscale) * 15; 
                vsp = -6; 
                
                image_blend = c_orange; // El enemigo brilla en naranja por el mega impacto
                alarm[0] = 40;       
            }
        }
    }
}

// --- SISTEMA DE SPRINT (DOBLE TOQUE) ---

// 1. Restar tiempo a los temporizadores (siempre se van agotando)
if (tiempo_toque_der > 0) tiempo_toque_der = tiempo_toque_der - 1;
if (tiempo_toque_izq > 0) tiempo_toque_izq = tiempo_toque_izq - 1;

// 2. Comprobar doble toque DERECHA
if (keyboard_check_pressed(vk_right)) 
{
    if (tiempo_toque_der > 0) 
    {
        corriendo = true; // ¡Doble toque detectado!
    }
    else 
    {
        tiempo_toque_der = 15; // Te da 15 fotogramas para hacer el segundo toque
    }
    tiempo_toque_izq = 0;
}

// 3. Comprobar doble toque IZQUIERDA
if (keyboard_check_pressed(vk_left)) 
{
    if (tiempo_toque_izq > 0) 
    {
        corriendo = true; // ¡Doble toque detectado!
    }
    else 
    {
        tiempo_toque_izq = 15; // Te da 15 fotogramas para hacer el segundo toque
    }
    tiempo_toque_der = 0;
}

// 4. Si sueltas AMBAS teclas, dejas de correr automáticamente
if (!keyboard_check(vk_right) && !keyboard_check(vk_left)) 
{
    corriendo = false;
}

// 5. Aplicar la velocidad final
if (corriendo == true) 
{
    walksp = velocidad_rapida;
}
else 
{
    walksp = velocidad_normal;
}
// ----------------------------------------

// 2. Calcular movimiento
var move = key_right - key_left;
if (keyboard_check(ord("A")) && has_control == true)
{
    move = 0;
    hsp = 0;
}

if (has_control == true)
{
    hsp = move * walksp;
}

vsp = vsp + grv;

// --- LÓGICA DEL SALTO Y DOBLE SALTO CON EFECTO ---

// 1. Recargar saltos al pisar el suelo
if (place_meeting(x, y + 1, obj_wall)) 
{
    saltos_restantes = 2; 
}

// 2. Saltar al pulsar Espacio
if (keyboard_check_pressed(vk_space) && has_control == true) 
{
    if (saltos_restantes > 0) 
    {
        // PRIMER SALTO (Desde el suelo)
        if (saltos_restantes == 2) 
        {
            vsp = -12; 
        } 
        // SEGUNDO SALTO (En el aire)
        else if (saltos_restantes == 1) 
        {
            vsp = -8; 
            
            // Aquí es donde "invocamos" la nube que creamos en la Parte 1
            var pies_y = y + 120; // 120 es la distancia hasta tus pies
            instance_create_depth(x, pies_y, depth + 1, obj_efecto_salto);
        }
        
        // Gastamos un salto
        saltos_restantes = saltos_restantes - 1;
    }
}
// 4. Colisión Horizontal
if (place_meeting(x + hsp, y, obj_wall)) {
    while (!place_meeting(x + sign(hsp), y, obj_wall)) {
        x = x + sign(hsp);
    }
    hsp = 0;
}
x = x + hsp;

// 5. Colisión Vertical
if (place_meeting(x, y + vsp, obj_wall)) {
    while (!place_meeting(x, y + sign(vsp), obj_wall)) {
        y = y + sign(vsp);
    }
    vsp = 0;
}
y = y + vsp;

// Corregir valores para que no crezcan sin control
stamina = clamp(stamina, 0, stamina_max);
if (hp < 0) hp = 0;

// --- GESTIÓN DE ANIMACIÓN ---

// Si no estamos en el suelo
if (!place_meeting(x, y + 1, obj_wall)) {
    // sprite_index = spr_player_jump;  <-- COMENTADO PARA QUE NO DE ERROR
    // Si ya creaste el sprite spr_player_jump, quita las // del principio
} 
else 
{
    // Si estamos en el suelo...
    if (hsp == 0) 
    {
        sprite_index = spr_player_idle; 
    } 
    else 
    {
        sprite_index = spr_player_walk;
        image_xscale = sign(hsp); 
    }
}

// --- AGACHARSE (FLECHA ABAJO) ---

// 1. Si pulsas Abajo y tienes los pies en el suelo...
if (keyboard_check(vk_down) && place_meeting(x, y + 1, obj_wall)) 
{
    // Si no estábamos agachados, nos agachamos ahora
    if (agachado == false) 
    {
        agachado = true;
        image_yscale = 0.5; // Aplasta tu personaje a la mitad de altura
        y = y + 60;         // Bajamos tu cuerpo para que no flotes
    }
    
    // Hacemos que no puedas caminar mientras te agachas 
    // (si quieres caminar agachado, borra esta línea)
    hsp = 0; 
}
// 2. Si sueltas la tecla Abajo...
else 
{
    // Si estábamos agachados, toca levantarse
    if (agachado == true) 
    {
        // TRUCO DE SEGURIDAD: Comprobamos que no haya un techo justo encima
        // para no quedarnos atascados dentro de la pared al crecer
        if (!place_meeting(x, y - 60, obj_wall)) 
        {
            agachado = false;
            image_yscale = 1; // Vuelves a tu altura normal
            y = y - 60;       // Subimos la cabeza a su sitio original
        }
    }
}
// --- CAMARA DINAMICA DEL ESCENARIO ---
view_enabled = true;
view_visible[0] = true;

var target_x = x;
var target_y = y;

if (instance_exists(obj_enemy))
{
    var enemigo_inst = instance_nearest(x, y, obj_enemy);
    target_x = (x + enemigo_inst.x) / 2;
    target_y = (y + enemigo_inst.y) / 2;
}

var vertical_offset = -40;
target_y += vertical_offset;

var view_w = view_wview[0];
var view_h = view_hview[0];
if (view_w > 0 && view_h > 0)
{
    var cam_x = clamp(target_x - view_w * 0.5, 0, room_width - view_w);
    var cam_y = clamp(target_y - view_h * 0.5, 0, room_height - view_h);
    var smooth = 0.16;
    view_xview[0] = lerp(view_xview[0], cam_x, smooth);
    view_yview[0] = lerp(view_yview[0], cam_y, smooth);
}

