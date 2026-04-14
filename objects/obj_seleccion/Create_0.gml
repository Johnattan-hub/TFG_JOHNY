// ============================================================
//  SELECCIÓN ACTUAL
// ============================================================
p1_sel  = -1; // -1 = sin seleccionar
cpu_sel = -1;

// ============================================================
//  COORDENADAS DE LAS TARJETAS (se calculan en Draw)
// ============================================================
card_w = 0;
card_h = 0;
cards_p1_x = array_create(2, 0);
cards_p2_x = array_create(2, 0);
cards_y = 0;

// Colores de cada personaje
color_p1   = make_color_rgb(74, 144, 212);  // Azul
color_cpu  = make_color_rgb(212, 74, 74);   // Rojo
color_card = make_color_rgb(20, 12, 34);