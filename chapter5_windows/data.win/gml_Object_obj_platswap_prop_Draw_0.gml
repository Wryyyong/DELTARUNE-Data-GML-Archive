if (fallmode == 1)
	draw_sprite_ext(spr_dropshadow, image_index, x + xoff + 17, y_dropshadow + yoff + 17, 2, 2, image_angle, image_blend, image_alpha);

if (offset_origin)
	draw_sprite_ext(sprite_index, image_index, x + xoff, y + yoff, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
else
	draw_self();
