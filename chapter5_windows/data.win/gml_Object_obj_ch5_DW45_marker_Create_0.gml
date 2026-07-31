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

	if (_target_object == 1200) {
		_u_sprite = 4386;
		_d_sprite = 4379;
		_l_sprite = 4383;
		_r_sprite = 4385;
	} else if (_target_object.name == "susie") {
		_u_sprite = 4388;
		_d_sprite = 2604;
		_l_sprite = 4303;
		_r_sprite = 4387;
	} else if (_target_object.name == "ralsei") {
		_u_sprite = 4899;
		_d_sprite = 3604;
		_l_sprite = 6962;
		_r_sprite = 4932;
	}

	update_sprite();
	_init = true;
};

update_sprite = function() {
	if (_target_object == -4)
		exit;

	if (_target_object == 1200) {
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
