linea = 0;

quien[0] = 0; quien[1] = 1; quien[2] = 0;
quien[3] = 1; quien[4] = 0; quien[5] = 1;
quien[6] = 0; quien[7] = 1; quien[8] = 0;
quien[9] = 1; quien[10] = 2;

nombre[0]  = "LUCHADOR";
nombre[1]  = "ENEMIGO";
nombre[2]  = "LUCHADOR";
nombre[3]  = "ENEMIGO";
nombre[4]  = "LUCHADOR";
nombre[5]  = "ENEMIGO";
nombre[6]  = "LUCHADOR";
nombre[7]  = "ENEMIGO";
nombre[8]  = "LUCHADOR";
nombre[9]  = "ENEMIGO";
nombre[10] = "DIOS";

texto[0]  = "Tu madre tiene una polla";
texto[1]  = "Que dices?";
texto[2]  = "Que ya la quisiera yo";
texto[3]  = "Eres tonto?";
texto[4]  = "Me dio pena por tu padre";
texto[5]  = "Eres autista";
texto[6]  = "El dia que se entero";
texto[7]  = "Te voy a matar";
texto[8]  = "Estoy mamadisimo cabron!!!";
texto[9]  = "AHHHHHHHHH!!!!!";
texto[10] = "Soy Dios ahhh";

total_lineas = 11;

texto_actual    = "";
char_index      = 0;
texto_mostrado  = "";
escribiendo     = false;
timer_escritura = 0;
velocidad_texto = 2;

puede_avanzar     = false;
dialogo_terminado = false;
parpadeo_timer    = 0;

texto_actual   = texto[0];
char_index     = 0;
texto_mostrado = "";
escribiendo    = true;
puede_avanzar  = false;

spr_p1[0]  = spr_player_idle;
spr_p1[1]  = spr_player_idle;
spr_p1[2]  = spr_player_idle;
spr_p1[3]  = spr_player_idle;
spr_p1[4]  = spr_player_idle;
spr_p1[5]  = spr_player_idle;
spr_p1[6]  = spr_player_idle;
spr_p1[7]  = spr_player_idle;
spr_p1[8]  = spr_player_golpe;
spr_p1[9]  = spr_player_golpe;
spr_p1[10] = spr_player_golpe;

spr_p2[0]  = spr_enemy;
spr_p2[1]  = spr_enemy;
spr_p2[2]  = spr_enemy;
spr_p2[3]  = spr_enemy;
spr_p2[4]  = spr_enemy;
spr_p2[5]  = spr_enemy;
spr_p2[6]  = spr_enemy;
spr_p2[7]  = spr_enemy;
spr_p2[8]  = spr_enemy;
spr_p2[9]  = spr_enemy;
spr_p2[10] = spr_enemy;

spr_p3[0]  = spr_dios;
spr_p3[1]  = spr_dios;
spr_p3[2]  = spr_dios;
spr_p3[3]  = spr_dios;
spr_p3[4]  = spr_dios;
spr_p3[5]  = spr_dios;
spr_p3[6]  = spr_dios;
spr_p3[7]  = spr_dios;
spr_p3[8]  = spr_dios;
spr_p3[9]  = spr_dios;
spr_p3[10] = spr_dios;