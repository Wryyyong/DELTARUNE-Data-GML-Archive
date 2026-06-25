if (init == 0) {
	init = 1;

	if (global.flag[encounterflag] == 1) {
		with (obj_terracotta_stationary_overworld) {
			if (attack_pattern == 2)
				instance_destroy();
		}
	}

	if (global.flag[encounterflag] > 1) {
		var t1 = -4;
		var t2 = -4;

		with (obj_terracotta_stationary_overworld) {
			if (attack_pattern == 2)
				t1 = self;
			else if (dropflagbit == 6)
				t2 = self;
		}

		if (t2 != -4) {
			var dx = t1.x - t2.x;
			var dy = t1.y - t2.y;
			t2.x += dx;
			t2.y += dy;

			with (t2.block) {
				x += dx;
				y += dy;
			}

			with (t2.interact) {
				x += dx;
				y += dy;
			}

			scr_depth(t2, -80);
		}

		if (t1 != -4) {
			var gm = scr_genmarker("repeat_encounter");

			if (gm != -4) {
				t1.x = gm.x;
				t1.y = gm.y;
				scr_depth(t1, -80);
			}
		}
	}
}
