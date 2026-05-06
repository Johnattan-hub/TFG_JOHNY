// 1. Moverse hacia adelante
x = x + hsp;

// 1.b Destruirse si choca con una pared
if (place_meeting(x, y, obj_wall)) 
{
    instance_destroy();
    exit;
}

// 2. Destruirse si pasa mucho tiempo (para que no viaje al infinito)
tiempo_vida = tiempo_vida - 1;
if (tiempo_vida <= 0) {
    instance_destroy();
}

// 3. Crear su propia hitbox para ver si choca con el enemigo
var ancho = 20; // Ancho del proyectil verde
var alto = 10;  // Alto del proyectil verde

var x1 = x - (ancho / 2);
var y1 = y - (alto / 2);
var x2 = x + (ancho / 2);
var y2 = y + (alto / 2);

var enemigo = collision_rectangle(x1, y1, x2, y2, obj_enemy, false, true);

// 4. Si choca con el enemigo...
if (enemigo != noone) 
{
    with (enemigo) 
    {
        hp = hp - 1;         
        has_control = false; 
        
        // Lo empujamos hacia atrás en la dirección que llevaba el proyectil
        hsp = sign(other.hsp) * 6; 
        vsp = -3; 
        
        image_blend = c_lime; // Se pone verde claro al recibir el disparo
        alarm[0] = 20;       
    }
    
    // Destruimos el proyectil porque ya impactó
    instance_destroy(); 
}