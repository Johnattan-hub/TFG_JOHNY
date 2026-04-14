	function key_to_name(keycode)
	{
	    switch (keycode)
	    {
	        case vk_left:    return "IZQ";
	        case vk_right:   return "DER";
	        case vk_up:      return "ARR";
	        case vk_down:    return "ABA";
	        case vk_space:   return "ESP";
	        case vk_enter:   return "ENT";
	        case vk_shift:   return "SHF";
	        case vk_control: return "CTR";
	        case vk_escape:  return "ESC";
	        case vk_backspace: return "BCK";
	        default:
	            // Para letras y números usamos chr()
	            if (keycode >= 65 && keycode <= 90)
	                return chr(keycode);
	            if (keycode >= 48 && keycode <= 57)
	                return string(keycode - 48);
	            return "?";
	    }
	}