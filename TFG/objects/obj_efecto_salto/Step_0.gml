radio = radio + 1.5;
tiempo_vida = tiempo_vida - 1;

if (tiempo_vida <= 0) 
{
    instance_destroy();
}