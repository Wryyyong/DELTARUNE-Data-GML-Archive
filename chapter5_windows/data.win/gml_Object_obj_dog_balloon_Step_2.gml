setxy((16 * facing) + x + 2, (y - 124 - 6 - fakey) + (sin(siner / 8) * floatrate) + 60, myint);

with (myint) {
	var cancheck = true;

	if (global.interact != 0)
		cancheck = false;

	with (obj_helditem) {
		if (held)
			cancheck = false;
	}

	if (cancheck) {
		if (myinteract < 3 && button1_p()) {
			var me = id;

			with (obj_mainchara) {
				var box0 = {
					x1: x + 4,
					y1: y + 56,
					x2: (x + 40) - 10,
					y2: y + 40 + 66
				};
				var box1 = {
					x1: x + 19,
					y1: y + 50,
					x2: x + 40 + 24,
					y2: y + 40 + 36
				};
				var box2 = {
					x1: x + 3,
					y1: y + 11,
					x2: (x + 40) - 12,
					y2: y + 40 + 25
				};
				var box3 = {
					x1: x - 25,
					y1: y + 50,
					x2: (x + 40) - 24,
					y2: y + 40 + 36
				};
				var box = [box0, box1, box2, box3];

				if (instance_exists(collision_rectangle(box[global.facing].x1, box[global.facing].y1, box[global.facing].x2, box[global.facing].y2, me, true, true)))
					me.myinteract = 3;
			}
		}

		if (!instance_exists(other.penciltext)) {
			if (myinteract == 3) {
				with (other)
					makeText();

				myinteract = 0;
			}
		}
	} else {
		myinteract = 0;
	}
}
