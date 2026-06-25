if (kr_sprite != -4 && kr_alpha > 0) {
	var xx = 0;
	var yy = 0;

	if (instance_exists(obj_mainchara)) {
		xx = obj_mainchara.x + 18;
		yy = obj_mainchara.y + 60 + 30;

		if (kr_sprite != spr_kris_plat_land) {
			xx -= 24;
			yy -= 40;
		}
	}

	if (instance_exists(obj_plat_player)) {
		xx = obj_plat_player.x;
		yy = obj_plat_player.y;
		kr_sprite = obj_plat_player.sprite_index;
		kr_imageindex = obj_plat_player.image_index;
	}

	draw_sprite_ext(kr_sprite, kr_imageindex, xx, yy, 2, 2, 0, c_black, kr_alpha);
}
