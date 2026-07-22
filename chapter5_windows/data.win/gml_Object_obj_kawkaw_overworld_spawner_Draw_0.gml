if (activated) {
	if (height_percent > 0) {
		var _final_percent = min(height_percent, 1);
		var _spr_trueheight = sprite_get_height(sprite_index);
		var _shakeamt = (height_percent < 1.5) ? irandom_range(-4, 4) : 0;
		draw_sprite_part_ext(sprite_index, image_index, 0, 0, sprite_width, _final_percent * _spr_trueheight, x + _shakeamt, y + ((1 - _final_percent) * sprite_height), image_xscale, image_yscale, image_blend, image_alpha);
	}

	if (height_percent < 1)
		scr_vfxsprite(choose(4019, 4017), random_range(bbox_left, bbox_right), bbox_bottom, depth - 5, 0.5, random(1), -1, 0.02);
}
