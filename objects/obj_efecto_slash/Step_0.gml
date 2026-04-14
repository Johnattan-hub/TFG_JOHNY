tiempo_vida--;
largo = min(largo + 12, 90); // Crece rápido hasta 90px
if (tiempo_vida <= 0) { instance_destroy(); exit; }