bbox = {
	x1: x + 26,
	x2: x + 26 + 36,
	y1: y + 102,
	y2: y + 102 + 26
};

if (x > xprevious)
	facing = 1;

if (x < xprevious)
	facing = 0;

var repositioned = 0;
var meetingxy = collision_rectangle(bbox.x1, bbox.y1, bbox.x2, bbox.y2, obj_solidblock, false, true);

if (!instance_exists(meetingxy))
	meetingxy = collision_rectangle(bbox.x1, bbox.y1, bbox.x2, bbox.y2, obj_solidenemy, false, true);

if (instance_exists(meetingxy)) {
	var meetingx = collision_rectangle(bbox.x1 - hspeed, bbox.y1, bbox.x2 - hspeed, bbox.y2, obj_solidblock, false, true);

	if (!instance_exists(meetingx))
		meetingx = collision_rectangle(bbox.x1 - hspeed, bbox.y1, bbox.x2 - hspeed, bbox.y2, obj_solidenemy, false, true);

	if (!instance_exists(meetingx)) {
		x -= hspeed;
		repositioned = 1;
	}

	if (!repositioned) {
		var meetingy = collision_rectangle(bbox.x1, bbox.y1 - vspeed, bbox.x2, bbox.y2 - vspeed, obj_solidblock, false, true);

		if (!instance_exists(meetingy))
			meetingy = collision_rectangle(bbox.x1, bbox.y1 - vspeed, bbox.x2, bbox.y2 - vspeed, obj_solidenemy, false, true);

		if (instance_exists(meetingy)) {
			y -= vspeed;
			repositioned = 1;
		}
	}

	if (!repositioned) {
		x -= hspeed;
		y -= vspeed;
	}
}

if (con < 120) {
	var dofight = false;
	var fbox = {
		x1: (x + 26) - 20,
		x2: x + 26 + 36 + 20,
		y1: (y + 102) - 40,
		y2: (y + 102 + 26) - 10
	};

	if (global.interact == 0 && instance_exists(collision_rectangle(fbox.x1, fbox.y1, fbox.x2, fbox.y2, obj_mainchara, false, true)))
		dofight = true;

	if (dofight == true) {
		with (object_index) {
			if (id != other.id) {
				with (scr_afterimage()) {
					if (other.facing == 1) {
						x += 88;
						image_xscale = -2;
					}

					y += (other.fake_height * 2);
				}

				instance_destroy();
			}
		}

		global.interact = 1;
		con = 120;
		btimer = 0;
		hspeed = 0;
		vspeed = 0;
		image_speed = 0;
		facing = 0;
	}
}

scr_depth_alt();
