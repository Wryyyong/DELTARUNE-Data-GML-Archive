if (!surface_exists(surf))
	surf = surface_create(w, h);

var floatamt = sin(siner / 15) * 4;
surface_set_target(surf);
draw_clear_alpha(c_white, 0);

if (scissors)
	draw_sprite_ext(spr_scissor_bullet, 0, aqua.x + 20, (aqua.y - 10) + floatamt, 2, 2, 90, c_white, 1);

with (aqua)
	draw_sprite_ext(sprite_index, image_index, x, y + floatamt, 2, 2, 0, c_white, 1);

surface_reset_target();
draw_surface(surf, x, y);
