_init = false;
_base_sprite = -4;
_spokes_sprite = -4;
_middle_sprite = -4;
_car_sprites = [];
_bg = instance_create(0, 0, obj_town_mid_bg);

with (_bg)
	depth = 1000000;

car_orbit = 95;
car_angle = -51;
car_special = -4;
car_sway = false;
car_sway_timer = 0;
rotate_speed = 0;
wheel_base_angle = 0;
timer = 0;
min_shake_angle = 20;

create_car = function() {
	var car_sprite = scr_marker(0, 0, spr_festival_ferris_car);
	return car_sprite;
};

init = function() {
	_base_sprite = scr_marker(x + 30, y - 120, spr_festival_ferris_base);
	_base_sprite.depth = depth;
	_spokes_sprite = scr_marker(160, -14, spr_festival_ferris_spokes);
	_spokes_sprite.depth = _base_sprite.depth - 10;

	for (var i = 0; i < 5; i++) {
		var car_sprite = create_car();
		car_sprite.depth = _spokes_sprite.depth - 10;
		_car_sprites[array_length(_car_sprites)] = car_sprite;

		if (i == 4)
			car_special = car_sprite;
	}

	_middle_sprite = scr_marker(_spokes_sprite.x, _spokes_sprite.y, spr_festival_ferris_middle);
	_middle_sprite.depth = _spokes_sprite.depth - 2;
	_init = true;
};

start = function() {
	rotate_speed = 0.1;
};

stop = function() {
	rotate_speed = 0;
};

reset = function() {
	stop();
	car_angle = -51;
	wheel_base_angle = 0;
};

shake = function() {
	car_sway = true;
	car_sway_timer = 0;
	min_shake_angle = 20;
};

shake_stop = function() {
	scr_lerpvar("min_shake_angle", min_shake_angle, 0, 30);
	scr_delay_var("car_sway", false, 31);
};
