if (cutting_bush > 0) {
	with (bush_arrangement.marker) {
		visible = 0;
		draw_sprite_part_ext(sprite_index, image_index, 0, 0, sprite_get_width(sprite_index), sprite_get_height(sprite_index) * (1 - (other.cutting_bush * 1.5)), x, y, image_xscale, image_yscale, image_blend, image_alpha);
	}
}
