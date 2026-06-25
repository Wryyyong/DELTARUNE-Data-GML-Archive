if (global.pause_plat)
	exit;

timer++;

if (timer > lifetime)
	instance_destroy();

if (timer == 1) {
}

if (timer == 2) {
	var _count = 8;
	var _angle = 120 / _count;
	var _start_angle = 0;
	scr_debug_print("sparks!");

	for (var i = 0; i < _count; i++) {
		var _spark = instance_create(x, y, obj_vfx_parry_sparks);

		with (_spark) {
			direction = _start_angle + (i * _angle) + random_range(-_angle / 2, _angle / 2);
			image_angle = direction;
			image_blend = other.image_blend;
			depth = other.depth + 1;
			image_xscale = 3;
			friction = 1.5;
			speed = random_range(10, 30);
			image_xscale = speed / 10;
		}
	}
}
