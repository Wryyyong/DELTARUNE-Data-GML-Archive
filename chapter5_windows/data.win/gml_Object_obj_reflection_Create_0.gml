autosprite = true;
stick = true;
owner = -4;
image_speed = 0;
init = 0;
reflection_enabled = true;
sprite_draw = -4;
_image_xscale = 0;
_image_yscale = 0;
_image_index = 0;
dodraw = false;
hitbox_height = 1;
fake_height = 0;
y_offset = 0;

draw_reflection = function(arg0, arg1, arg2) {
	if (!reflection_enabled)
		exit;

	if (sprite_draw == -4)
		exit;

	var xxx = x;
	var yyy = y;
	x -= arg0;
	var sh = _image_yscale * sprite_get_height(sprite_draw);
	y = (y - arg1) + sh + (fake_height * 4);
	y += (sh + y_offset);
	shader_set_uniform_f(arg2, (yyy + sh) - arg1);
	_image_yscale = -_image_yscale;
	draw_sprite_ext(sprite_draw, _image_index, x, y, _image_xscale, _image_yscale, image_angle, image_blend, image_alpha);
	_image_yscale = -_image_yscale;
	x = xxx;
	y = yyy;
};
