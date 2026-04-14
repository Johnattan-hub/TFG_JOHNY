if (cuenta_activa)
{
    cuenta_timer--;
    
    if (cuenta_timer <= 0)
    {
        cuenta_timer = 60;
        cuenta_atras--;
        
        if (cuenta_atras == 2) cuenta_texto = "2";
        else if (cuenta_atras == 1) cuenta_texto = "1";
        else if (cuenta_atras == 0)
        {
            cuenta_texto = "FIGHT!";
            // Dar control al jugador y al enemigo
            if (instance_exists(obj_player))  obj_player.has_control  = true;
            if (instance_exists(obj_enemy))   obj_enemy.has_control   = true;
        }
        else if (cuenta_atras < 0)
        {
            cuenta_activa = false;
            cuenta_texto = "";
        }
    }
}