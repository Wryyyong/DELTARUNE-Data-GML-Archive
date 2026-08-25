impacted = 1;
bounces = 0;
shake = 10;
hspeed = 0;
vspeed = 0;
cam.accel = 0;

with (obj_caterpillar_dash)
	bonk_x = other.x;

if (!instance_exists(obj_mainchara))
	instance_create(x - 19, y - 38, obj_mainchara);

with (obj_mainchara) {
	x = other.x - 19;
	y = other.y - 38;

	if (instance_place(x, y, obj_solidblock))
		x -= other.hspeed;

	if (instance_place(x, y, obj_solidblock)) {
		x = other.last_openX - 19;
		y = other.last_openY - 38;
	}

	nudgex = other.nudgex;
	nudgey = other.nudgey;
}

with (obj_caterpillar_dash) {
	var cp = instance_create(x, y, obj_caterpillarchara);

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

		if (name == "ralsei")
			y -= 60;

		if (name == "susie")
			y -= 38;
	}

	instance_destroy();
}

scr_caterpillar_interpolate("all");
instance_destroy();
