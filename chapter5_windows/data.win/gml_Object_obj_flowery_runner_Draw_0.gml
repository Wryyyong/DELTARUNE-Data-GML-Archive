if (i_ex(obj_heart))
	x_offset = obj_heart.x_offset;

if (flash)
	gpu_set_fog(1, c_white, 1, 1);

draw_sprite_ext(sprite_index, image_index, x + x_offset, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);

if (flash)
	gpu_set_fog(0, c_white, 1, 1);
