if (drown)
	exit;

if (jumping) {
	alarm[2] = 1;
	exit;
}

if (!instance_exists(obj_mainchara))
	instance_create(x - 19, y - 38, obj_mainchara);

with (obj_mainchara) {
	x = other.x - 19;
	y = other.y - 38;
	global.facing = 1;

	if (other.image_xscale < 0)
		global.facing = 3;

	if (instance_place(x, y, obj_solidblock))
		x -= other.hspeed;

	if (instance_place(x, y, obj_solidblock)) {
		x = other.last_openX - 19;
		y = other.last_openY - 38;
	}

	for (var iter = 0; place_meeting(x, y, obj_solidblock) && iter < 5; iter++)
		y -= 2;

	for (var iter = 0; place_meeting(x, y, obj_solidblock) && iter < 5; iter++) {
		if (iter == 0)
			y += 10;

		y += 2;
	}

	nudgex = other.nudgex;
	nudgey = other.nudgey;
}

var impac = impacted;

with (obj_caterpillar_dash) {
	var _d = depth;
	var cp = instance_create_depth(x, y, depth, obj_caterpillarchara);

	with (cp) {
		name = other.name;
		initialize();

		if (name == "ralsei") {
			target = 24;
			global.cinstance[1] = id;
		} else {
			global.cinstance[0] = id;
		}

		x = other.x;
		y = other.y;
		parent = obj_mainchara;

		if (!impac) {
			x -= 24;
			y -= 46;

			if (other.image_xscale < 0)
				x += sprite_width;
		} else {
			scr_debug_print(string(other.image_xscale));

			if (other.image_xscale < 0)
				x += other.sprite_width;
		}

		scr_caterpillar_interpolate();

		for (var i = 0; i <= target; i++)
			facing[i] = global.facing;

		depth = _d;
		ignoredepth = 1;
		scr_delay_var("ignoredepth", 0, 3);
	}

	instance_destroy();
}

instance_destroy();
