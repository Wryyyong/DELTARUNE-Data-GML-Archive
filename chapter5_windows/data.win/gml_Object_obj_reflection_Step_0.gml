if (!init) {
	init = true;
	sprite_draw = sprite_index;
	_image_xscale = image_xscale;
	_image_yscale = image_yscale;
	_image_index = image_index;
	image_xscale = sprite_width;
	image_yscale = sprite_height * hitbox_height;
	sprite_index = spr_pxwhite;
}

if (instance_exists(owner)) {
	if (stick) {
		x = owner.x;
		y = owner.y;
	}

	if (autosprite) {
		sprite_draw = owner.sprite_index;
		_image_xscale = owner.image_xscale;
		_image_yscale = owner.image_yscale;
		_image_index = owner.image_index;
	}
}
