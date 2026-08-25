if (mouse_check_button_released(mb_left))
	scr_make_ripple(mouse_x, mouse_y, undefined, undefined, undefined, undefined, undefined, -9999);

if (mouse_check_button_released(mb_right))
	scr_make_ripple(mouse_x, mouse_y, undefined, 65535, undefined, undefined, undefined, obj_mainchara.depth + 100, undefined, undefined, undefined, undefined, 2);
