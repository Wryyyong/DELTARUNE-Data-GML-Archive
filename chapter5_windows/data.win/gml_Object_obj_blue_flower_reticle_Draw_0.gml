draw_self();

if (alarm[0] != -1 || alarm[1] != -1)
	draw_sprite_ext(spr_enemy_yellow_reticle, 0, x, y, image_xscale, image_yscale, 0, reticle_color, 1);
