image_xscale = -2;
image_yscale = 2;
image_speed = 0.2;
walkcon = 0;
walktimer = 0;
defeated = 0;
spawnmessage = false;
body = -4;
wings = -4;

make_starwalker = function() {
	if (walkcon == 1) {
		visible = 0;
		wings = scr_dark_marker(x + 92, y + 74, spr_starwalker_wings_tropical);
		wings.image_index = image_index;

		with (wings) {
			image_speed = 0.2;
			depth = other.depth + 100;
			hspeed = 5;
			vspeed = -1;
			gravity_direction = 90;
			gravity = 0.2;
		}

		body = scr_dark_marker(x + 110, y + 52, spr_starwalker_walk_tropical);

		with (body) {
			depth = other.depth - 10000;
			image_speed = 0;
			vspeed = 8;
			image_speed = 0;
			image_xscale = -2;
		}

		walkcon = 2;

		if (spawnmessage) {
		}
	}

	if (walkcon == 2) {
		walktimer += 1;

		if (walktimer >= 20) {
			with (body)
				scr_depth();

			hspeed = -7;

			with (body) {
				vspeed = 0;
				hspeed = -7;
				image_speed = 0.25;
			}

			walkcon = 3;
			walktimer = 0;
		}
	}
};
