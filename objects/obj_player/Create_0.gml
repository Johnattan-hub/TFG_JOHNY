// Velocidades
hsp = 0;        // Velocidad horizontal
vsp = 0;        // Velocidad vertical
grv = 0.5;      // Gravedad
walksp = 4;     // Velocidad de caminata
has_control = true; // Variable nueva
hp = 15; // Tu vida

// Estado del personaje
state = "IDLE";

saltos_restantes = 2; // Número de saltos disponibles
parry_activo = 0; // Temporizador para la ventana de bloqueo

stamina = 0;        // La energía actual (empieza vacía)
stamina_max = 100;  // El tope máximo de energía
hp_max = 15;        // Vida máxima

agachado = false; // Nos dirá si el personaje está agachado o de pie

tiempo_toque_der = 0;   // Temporizador para doble toque derecha
tiempo_toque_izq = 0;   // Temporizador para doble toque izquierda
corriendo = false;      // Nos dice si estamos en modo sprint

velocidad_normal = 4;   // Pon aquí la velocidad normal que ya usabas en tu juego
velocidad_rapida = 8;   // La velocidad a la que irá al hacer doble toque