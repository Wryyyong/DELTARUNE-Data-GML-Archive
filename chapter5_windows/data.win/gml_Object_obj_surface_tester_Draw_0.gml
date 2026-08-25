if (!surface_exists(surf))
	surf = surface_create(220, 140);

surface_set_target(surf);
draw_clear_alpha(c_black, 0);
surface_reset_target();
draw_surface_centered(surf, x, y + 200);
draw_sprite_ext(spr_crosshair, 0, x, y + 200, 2, 2, 0, c_blue, 1);
draw_surface_centered_ext(surf, x, y, 1 + (sin((timer / 200) * pi) * 0.2), 1 + (cos((timer / 300) * pi) * 0.2), timer, 16777215, 1);
draw_sprite_ext(spr_crosshair, 0, x, y, 2, 2, 0, c_red, 1);
timer++;
