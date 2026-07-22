_siner = 0;
_target_object = -4;
_u_sprite = -4;
_d_sprite = -4;
_l_sprite = -4;
_r_sprite = -4;
image_speed = 0;
image_xscale = 2;
image_yscale = 2;
_init = false;

init = function(arg0) {
	sprite_index = arg0;
	_init = true;
};

init_target = function(arg0) {
	_target_object = arg0;

	if (_target_object == 1198) {
		_u_sprite = 4376;
		_d_sprite = 4369;
		_l_sprite = 4373;
		_r_sprite = 4375;
	} else if (_target_object.name == "susie") {
		_u_sprite = 4378;
		_d_sprite = 2602;
		_l_sprite = 4293;
		_r_sprite = 4377;
	} else if (_target_object.name == "ralsei") {
		_u_sprite = 4888;
		_d_sprite = 3598;
		_l_sprite = 6950;
		_r_sprite = 4921;
	}

	update_sprite();
	_init = true;
};

update_sprite = function() {
	if (_target_object == -4)
		exit;

	if (_target_object == 1198) {
		if (global.facing == 0)
			sprite_index = _d_sprite;

		if (global.facing == 1)
			sprite_index = _r_sprite;

		if (global.facing == 2)
			sprite_index = _u_sprite;

		if (global.facing == 3)
			sprite_index = _l_sprite;
	} else if (_target_object.sprite_index == _target_object.dsprite) {
		sprite_index = _d_sprite;
	} else if (_target_object.sprite_index == _target_object.usprite) {
		sprite_index = _u_sprite;
	} else if (_target_object.sprite_index == _target_object.rsprite) {
		sprite_index = _r_sprite;
	} else if (_target_object.sprite_index == _target_object.lsprite) {
		sprite_index = _l_sprite;
	}

	x = _target_object.x;
	y = _target_object.y;
	image_index = _target_object.image_index;
	depth = _target_object.depth;
};
