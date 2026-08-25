with (obj_regularbullet) {
	if (sprite_index == spr_enemy_blue_flower_reticle) {
		if (reticle)
			draw_sprite_ext(spr_enemy_yellow_reticle, 0, x, y, image_xscale, image_yscale, 0, ((global.time % 4) < 2) ? c_white : c_red, 1);
	}
}
