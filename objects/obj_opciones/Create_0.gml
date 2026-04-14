// Inicializar globals por si obj_controles no los ha creado aún
	if (!variable_global_exists("preset_activo")) global.preset_activo = 0;
	if (!variable_global_exists("arriba"))    global.arriba    = vk_up;
	if (!variable_global_exists("abajo"))     global.abajo     = vk_down;
	if (!variable_global_exists("izq"))       global.izq       = vk_left;
	if (!variable_global_exists("der"))       global.der       = vk_right;
	if (!variable_global_exists("salto"))     global.salto     = vk_space;
	if (!variable_global_exists("punio"))     global.punio     = ord("X");
	if (!variable_global_exists("patada"))    global.patada    = ord("Z");
	if (!variable_global_exists("proyectil")) global.proyectil = ord("C");
	if (!variable_global_exists("molotov"))   global.molotov   = ord("D");
	if (!variable_global_exists("parry"))     global.parry     = ord("S");
	if (!variable_global_exists("cargar"))    global.cargar    = ord("A");
	if (!variable_global_exists("mega"))      global.mega      = ord("F");

	esperando_tecla   = false;
	fila_seleccionada = -1;


// Panel de botones: posición Y de cada fila
	menu_x = room_width / 2;
	menu_y = 120;
	fila_alto = 40;

// Nombres de cada acción para mostrar en pantalla
	nombres[0]  = "MOVER IZQ";
	nombres[1]  = "MOVER DER";
	nombres[2]  = "SALTAR";
	nombres[3]  = "PUÑETAZO";
	nombres[4]  = "PATADA";
	nombres[5]  = "PROYECTIL";
	nombres[6]  = "MOLOTOV";
	nombres[7]  = "PARRY";
	nombres[8]  = "CARGAR";
	nombres[9]  = "MEGA GOLPE";

// Globals que corresponden a cada fila
	global_keys[0]  = "izq";
	global_keys[1]  = "der";
	global_keys[2]  = "salto";
	global_keys[3]  = "punio";
	global_keys[4]  = "patada";
	global_keys[5]  = "proyectil";
	global_keys[6]  = "molotov";
	global_keys[7]  = "parry";
	global_keys[8]  = "cargar";
	global_keys[9]  = "mega";

// Estado del remapeo
	esperando_tecla = false;  // Si estamos esperando que el jugador pulse una tecla
	fila_seleccionada = -1;   // Qué fila está siendo remapeada
	
// Guardamos los controles actuales por si el jugador cancela
backup_izq       = global.izq;
backup_der       = global.der;
backup_arriba    = global.arriba;
backup_abajo     = global.abajo;
backup_salto     = global.salto;
backup_punio     = global.punio;
backup_patada    = global.patada;
backup_proyectil = global.proyectil;
backup_molotov   = global.molotov;
backup_parry     = global.parry;
backup_cargar    = global.cargar;
backup_mega      = global.mega;
backup_preset    = global.preset_activo;