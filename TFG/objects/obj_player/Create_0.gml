// Velocidades
hsp = 0;        // Velocidad horizontal
vsp = 0;        // Velocidad vertical
grv = 0.5;      // Gravedad
walksp = 4;     // Velocidad de caminata
has_control = true; // Variable nueva
hp = 15; // Tu vida

// Estado del personaje
state = "IDLE";

parry_activo = 0; // Temporizador para la ventana de bloqueo

stamina = 0;        // La energía actual (empieza vacía)
stamina_max = 100;  // El tope máximo de energía