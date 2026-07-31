if (global.interact == 0)
	siner++;

if (state == "watering") {
	var breakWatering = false;

	with (obj_wateringcan) {
		if (held)
			breakWatering = true;
	}

	if (breakWatering) {
		timer = 0;
		con = 0;
		state = "chasing";
		spd = 0;
	}

	var activecount = 0;

	with (obj_dw_dogballoon) {
		if (!solved) {
			for (var i = 0; i < 6; i++) {
				with (fl[i]) {
					if (active)
						activecount++;
				}
			}
		} else {
			activecount = 0.8;
		}
	}

	var flyspeed = lerp(2, 20, activecount / 6);

	if (con == 0) {
		with (obj_dw_dogballoon)
			fl[other.index].watered = 60;

		index = scr_wrap(index + 1, 0, 5);
		startloc = {
			x: x,
			y: y
		};
		nextloc = {
			x: (obj_dw_dogballoon.fl[index].x - 12) + 12 + 12,
			y: obj_dw_dogballoon.fl[index].y + 22
		};
		rate = round(lerp(2, 20, activecount / 6));
		var waittime = scr_returnwait_instance(startloc, nextloc, rate);
		timer = 0;
		con = 1;
	}

	if (con == 1) {
		if (global.interact == 0) {
			timer++;
			var dir = point_direction(x, y, nextloc.x, nextloc.y);
			var dist = point_distance(x, y, nextloc.x, nextloc.y);
			var newx = x + lengthdir_x(min(flyspeed, dist), dir);
			var newy = y + lengthdir_y(min(flyspeed, dist), dir);

			if (abs(newx - x) > 0) {
				if (newx > x)
					facing = 1;
				else
					facing = 0;
			}

			x = newx;
			y = newy;
			dist = point_distance(x, y, nextloc.x, nextloc.y);

			if (dist < 1) {
				facing = 0;
				x = nextloc.x;
				y = nextloc.y;
				con = 1.9;
				timer = 0;
			}
		}
	}

	if (con == 1.9) {
		timer++;
		var waittime = 15;

		if (timer >= waittime) {
			con = 2;
			timer = 0;
		}
	}

	if (con == 2) {
		var endpt = -16;
		var descendrate = round(lerp(2, 5, activecount / 6));
		fakey = max(fakey - descendrate, endpt);

		if (fakey == endpt) {
			con = 2.9;
			timer = 0;
		}
	}

	if (con == 2.9) {
		timer++;
		var flowerwait = round(lerp(8, 2, activecount / 6));

		if (timer >= flowerwait) {
			dogsprite = 8060;
			var loc = {
				x: (x - 2) + (48 * facing),
				y: ((y - fakey) + (sin(siner / 8) * floatrate)) - 53
			};
			makesparkle(loc.x, loc.y);
			con = 3;
		}
	}

	if (con == 3) {
		timer++;
		var waitrate = round(lerp(15, 6, activecount / 6));

		if (timer >= waitrate) {
			dogsprite = 4715;
			timer = 0;
			con = 4;
		}
	}

	if (con == 4) {
		var ascendrate = round(lerp(2, 5, activecount / 6));
		fakey = min(fakey + ascendrate, yheight);

		if (fakey == yheight) {
			con = 4.1;
			timer = 0;
		}
	}

	if (con == 4.1) {
		timer++;
		var waittime = 15;

		if (timer >= waittime) {
			con = 0;
			timer = 0;
		}
	}
} else if (state == "chasing") {
	var breakChasing = false;

	with (obj_wateringcan) {
		if (!held)
			breakChasing = true;
	}

	if (breakChasing) {
		timer = 0;
		con = 0;
		state = "watering";
		spd = 0;
	}

	var targ = {
		x: obj_mainchara.x - 20,
		y: obj_mainchara.y + 66
	};
	fakey = lerp(fakey, 40, 0.05);
	spd = lerp(spd, 8, 1/30);
	var dist = point_distance(x, y, targ.x, targ.y);
	var dir = point_direction(x, y, targ.x, targ.y);
	var newx = x + lengthdir_x(min(spd, dist), dir);
	var newy = y + lengthdir_y(min(spd, dist), dir);
	x = round(lerp(x, newx, 0.9));
	y = round(lerp(y, newy, 0.9));

	if (abs(newx - x) > 0.5) {
		if (newx > x)
			facing = 1;
		else
			facing = 0;
	}

	if (point_distance(x, y, targ.x, targ.y) < 8) {
		global.facing = 0;

		with (obj_wateringcan) {
			held = false;
			event_user(1);
			x = room_width * 2;
		}

		with (obj_mainchara) {
			holding_item = -4;
			sprite_index = spr_krisd_dark;
		}

		makewateringcanmarker();
		state = "returning";
		snd_play(snd_item, 1, 0.5);
		spd = 0;
	}
} else if (state == "returning") {
	var targx = pedloc.x - 32;
	var targy = pedloc.y + 60;
	fakey = lerp(fakey, yheight, 0.05);
	spd = lerp(spd, 10, 0.05);
	var dist = point_distance(x, y, targx, targy);
	var dir = point_direction(x, y, targx, targy);
	var newx = x + lengthdir_x(min(spd, dist), dir);
	var newy = y + lengthdir_y(min(spd, dist), dir);
	setxy(newx, newy);

	if (abs(newx - x) > 0.5) {
		if (newx > x)
			facing = 1;
		else
			facing = 0;
	}

	if (dist < 120)
		facing = 1;

	if (point_distance(x, y, targx, targy) < 2) {
		with (wateringcanmarker)
			drop();

		state = "watering";
		con = 0;
		timer = 0;
	}
}

depth = 100000 - ((y * 10) + 50);
floatrate = lerp(0, 6, clamp(fakey / 2 / yheight / 2, 0, 1));
