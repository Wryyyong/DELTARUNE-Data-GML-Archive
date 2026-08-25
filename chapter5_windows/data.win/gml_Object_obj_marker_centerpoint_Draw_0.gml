var offset_x = (sprite_width / 2) - (sprite_get_xoffset(sprite_index) * image_xscale);
var offset_y = (sprite_height / 2) - (sprite_get_yoffset(sprite_index) * image_yscale);
var rotated_x = lengthdir_x(offset_x, image_angle) - lengthdir_y(offset_y, image_angle);
var rotated_y = lengthdir_y(offset_x, image_angle) + lengthdir_x(offset_y, image_angle);
var xloc = x - rotated_x;
var yloc = y - rotated_y;
var remblend = gpu_get_blendmode();
gpu_set_blendmode(blend);

if (fog) {
	gpu_set_fog(true, image_blend, 0, 0);
	draw_sprite_ext(sprite_index, image_index, xloc, yloc, image_xscale, image_yscale, image_angle, c_white, image_alpha);
	gpu_set_fog(false, c_white, 0, 0);
} else {
	draw_sprite_ext(sprite_index, image_index, xloc, yloc, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}

gpu_set_blendmode(remblend);

if (draw_func != -1)
	draw_func();
