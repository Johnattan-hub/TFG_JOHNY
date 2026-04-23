// Globals seguros
if (!variable_global_exists("dios_desbloqueado"))
    global.dios_desbloqueado = false;
if (!variable_global_exists("p1_personaje"))
    global.p1_personaje = 0;
if (!variable_global_exists("cpu_personaje"))
    global.cpu_personaje = 0;

// Selección actual
p1_sel  = -1;
cpu_sel = -1;

// Coordenadas tarjetas
card_w = 0;
card_h = 0;
cards_p1_x = array_create(2, 0);
cards_p2_x = array_create(2, 0);
cards_y = 0;

// Colores
color_p1   = make_color_rgb(74, 144, 212);
color_cpu  = make_color_rgb(212, 74, 74);
color_card = make_color_rgb(20, 12, 34);

// Páginas
p1_pagina  = 0;
cpu_pagina = 0;

// Flechas (se calculan en Draw, inicializamos aquí)
flecha_p1_izq_x = 0;
flecha_p1_der_x = 0;
flecha_p2_izq_x = 0;
flecha_p2_der_x = 0;
flecha_y = 0;
flecha_h = 24;
flecha_w = 20;

// Botones
btn_volver_x = 0;
btn_luchar_x = 0;
btn_y_pos    = 0;
btn_ancho    = 0;