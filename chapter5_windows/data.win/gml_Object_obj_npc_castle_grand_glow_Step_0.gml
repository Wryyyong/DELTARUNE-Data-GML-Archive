if (sprite_index == -4)
	exit;

_timer++;

if (_timer == 1) {
	snd_play(snd_sparkle_glock);
	scr_lerp_var_instance(id, "_anim_y", y, -100, 60, 3, "out");
	scr_lerp_var_instance(id, "_anim_alpha", 1, 0, 40);
}

if ((_timer % 2) == 1) {
	var after_image = scr_afterimage();
	after_image.image_index = _anim_index;
	after_image.image_speed = _anim_speed;
	after_image.image_alpha = _anim_alpha;
	after_image.x = _anim_x;
	after_image.y = _anim_y + 10;
	after_image.depth = depth - 10;
}

if ((_timer % 2) == 1) {
	if (_anim_y > -40) {
		var shine = instance_create(_anim_x + sprite_get_width(sprite_index) + irandom_range(-40, 40), _anim_y + 56, obj_afterimage);
		shine.image_speed = 0.25;
		shine.image_alpha = 1;
		shine.sprite_index = spr_shine;
		shine.visible = true;
		shine.gravity = 0.25;
		shine.depth = depth - 20;
		scr_darksize(shine);
	}
}

if (_timer == 35)
	clean_up();
