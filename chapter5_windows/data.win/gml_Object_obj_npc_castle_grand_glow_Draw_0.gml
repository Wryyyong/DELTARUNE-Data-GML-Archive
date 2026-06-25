if (sprite_index == -4)
	exit;

_anim_index += _anim_speed;
draw_sprite_ext(sprite_index, _anim_index, _anim_x, _anim_y, 2, 2, 0, c_white, _anim_alpha);
