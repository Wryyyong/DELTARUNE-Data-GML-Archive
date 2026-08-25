draw_self();

if (reticle)
	draw_sprite_ext(spr_enemy_yellow_reticle, 0, x, y, image_xscale, image_yscale, 0, ((global.time % 4) < 2) ? c_white : c_red, 1);
