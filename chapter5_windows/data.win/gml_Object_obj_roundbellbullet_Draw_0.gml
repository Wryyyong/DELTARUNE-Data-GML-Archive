if (phase == 2) {
	draw_sprite_ext(sprite_index, -1, x - (hspeed * 3), y - (hspeed * 3), image_xscale, image_yscale, image_angle, image_blend, 0.25);
	draw_sprite_ext(sprite_index, -1, x - (hspeed * 1.5), y - (vspeed * 1.5), image_xscale, image_yscale, image_angle, image_blend, 0.5);
}

if (phase == 1)
	draw_sprite_ext(sprite_index, -1, x + lengthdir_x(3, shake_dir), y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
else
	draw_self();
