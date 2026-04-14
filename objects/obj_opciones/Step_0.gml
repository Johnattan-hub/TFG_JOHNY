// Coordenadas del ratón en espacio GUI (esto era el bug principal)
	var mx = device_mouse_x_to_gui(0);
	var my = device_mouse_y_to_gui(0);

// ============================================================
//  PRESET FLECHAS (tecla 1)
// ============================================================
	if (keyboard_check_pressed(ord("1")))
	{
	    global.izq       = vk_left;
	    global.der       = vk_right;
	    global.arriba    = vk_up;
	    global.abajo     = vk_down;
	    global.salto     = vk_space;
	    global.punio     = ord("X");
	    global.patada    = ord("Z");
	    global.proyectil = ord("C");
	    global.molotov   = ord("D");
	    global.parry     = ord("S");
	    global.cargar    = ord("A");
	    global.mega      = ord("F");
	    global.preset_activo = 0;
	    esperando_tecla = false;
	}

// ============================================================
//  PRESET WASD (tecla 2)
// ============================================================
	if (keyboard_check_pressed(ord("2")))
	{
	    global.izq       = ord("A");
	    global.der       = ord("D");
	    global.arriba    = ord("W");
	    global.abajo     = ord("S");
	    global.salto     = vk_space;
	    global.punio     = ord("J");
	    global.patada    = ord("K");
	    global.proyectil = ord("L");
	    global.molotov   = ord("U");
	    global.parry     = ord("H");
	    global.cargar    = ord("G");
	    global.mega      = ord("I");
	    global.preset_activo = 1;
	    esperando_tecla = false;
	}

// ============================================================
//  CLIC EN TARJETAS DE PRESET
// ============================================================
	if (mouse_check_button_pressed(mb_left) && !esperando_tecla)
	{
	    for (var i = 0; i < 3; i++)
	    {
	        if (mx > card_x[i] && mx < card_x[i] + card_w
	        &&  my > card_y_pos && my < card_y_pos + card_h)
	        {
	            global.preset_activo = i;
	            if (i == 0)
	            {
	                global.izq = vk_left; global.der = vk_right;
	                global.arriba = vk_up; global.abajo = vk_down;
	                global.salto = vk_space;
	                global.punio = ord("X"); global.patada = ord("Z");
	                global.proyectil = ord("C"); global.molotov = ord("D");
	                global.mega = ord("F"); global.parry= ord("S");
					global.cargar = ord("A");
	            }
	            else if (i == 1)
	            {
	                global.izq = ord("A"); global.der = ord("D");
	                global.arriba = ord("W"); global.abajo = ord("S");
	                global.salto = vk_space;
	                global.punio = ord("J"); global.patada = ord("K");
	                global.proyectil = ord("L"); global.molotov = ord("U");
	                global.mega = ord("I"); global.parry= ord("H");
					global.cargar = ord("G");
	            }
	        }
	    }
	}

// ============================================================
//  CLIC EN FILAS DE TECLAS
// ============================================================
	var gw = display_get_gui_width();
	var gw_cx = gw / 2;
	var col1x = gw_cx - 280;
	var col2x = gw_cx + 10;
	var fila_w = 268;

	if (mouse_check_button_pressed(mb_left) && !esperando_tecla)
	{
	    for (var i = 0; i < 12; i++)
	    {
	        var colx = (i mod 2 == 0) ? col1x : col2x;
	        var fy   = ctrl_grid_y + (floor(i/2) * ctrl_fila_h);

	        // Solo la cajita de la tecla es clickable (parte derecha de la fila)
	        if (mx > colx + fila_w - 46 && mx < colx + fila_w - 4
	        &&  my > fy + 3 && my < fy + 25)
	        {
	            fila_seleccionada = i;
	            esperando_tecla = true;
	            global.preset_activo = 2;
	        }
	    }
	}

// ============================================================
//  CAPTURAR NUEVA TECLA
// ============================================================
	if (esperando_tecla && keyboard_lastkey != 0)
	{
	    var nueva = keyboard_lastkey;
	    keyboard_lastkey = 0;

	    switch (fila_seleccionada)
	    {
	        case 0:  global.arriba    = nueva; break;
		    case 1:  global.abajo     = nueva; break;
		    case 2:  global.izq       = nueva; break;
		    case 3:  global.der       = nueva; break;
		    case 4:  global.salto     = nueva; break;
		    case 5:  global.punio     = nueva; break;
		    case 6:  global.patada    = nueva; break;
		    case 7:  global.proyectil = nueva; break;
		    case 8:  global.molotov   = nueva; break;
		    case 9:  global.parry     = nueva; break;
		    case 10: global.cargar    = nueva; break;
		    case 11: global.mega      = nueva; break;
	    }

	    esperando_tecla = false;
	    fila_seleccionada = -1;
	}

// ============================================================
//  BOTONES — fuera de cualquier otro if
// ============================================================
if (mouse_check_button_pressed(mb_left))
{
    mx = device_mouse_x_to_gui(0);
    my = device_mouse_y_to_gui(0);

    // Cancelar: restaura los globals originales y vuelve
    if (mx > btn_cancelar_x && mx < btn_cancelar_x + btn_w
    &&  my > btn_y_pos && my < btn_y_pos + 32)
    {
        global.izq       = backup_izq;
        global.der       = backup_der;
        global.arriba    = backup_arriba;
        global.abajo     = backup_abajo;
        global.salto     = backup_salto;
        global.punio     = backup_punio;
        global.patada    = backup_patada;
        global.proyectil = backup_proyectil;
        global.molotov   = backup_molotov;
        global.parry     = backup_parry;
        global.cargar    = backup_cargar;
        global.mega      = backup_mega;
        room_goto(rm_menu);
    }

    // Guardar: simplemente vuelve
    if (mx > btn_guardar_x && mx < btn_guardar_x + btn_w
    &&  my > btn_y_pos && my < btn_y_pos + 32)
    {
        room_goto(rm_menu);
    }
}
// ============================================================
//  ESCAPE PARA VOLVER
// ============================================================
	if (keyboard_check_pressed(vk_escape))
	    room_goto(rm_menu);