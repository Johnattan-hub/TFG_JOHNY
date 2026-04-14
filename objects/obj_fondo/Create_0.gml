if (variable_instance_exists(id, "animacion_ya_vista") && animacion_ya_vista)
{
    image_speed = 0;
    image_index = image_number - 1;

    if (instance_exists(obj_boton_cpu))      obj_boton_cpu.visible      = true;
    if (instance_exists(obj_boton_salir))    obj_boton_salir.visible    = true;
    if (instance_exists(obj_boton_historia)) obj_boton_historia.visible = true;
    if (instance_exists(obj_boton_opciones)) obj_boton_opciones.visible = true;
}
else
{
    animacion_ya_vista = false;
}

