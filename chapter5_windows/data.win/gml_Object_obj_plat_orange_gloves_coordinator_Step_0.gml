if (global.pause_plat)
	exit;

if (!instance_exists(right_glove) && !instance_exists(left_glove)) {
	instance_destroy();
	exit;
}

contimer++;

if (phase == 0) {
	if (con == -1) {
		if (left_glove.con == -1)
			con = 0;
	}

	if (con == -2 && instance_exists(right_glove)) {
		phase++;
		con = -1;
	}

	if (con == 0) {
		if (left_glove.hp < 62) {
			var cx = camerax();
			var offset = left_glove.xstart - cx;

			with (instance_create((cx + 640) - offset, left_glove.ystart, obj_flower_spawner)) {
				targetscale = 1;
				obj_index = 605;
				silent = true;
				_memory = {
					uses_coordinator: true,
					enemy_wave: "glove1"
				};
			}

			con = -2;
		} else {
			con = -1;
			contimer = 0;

			if (left_glove.con != 102)
				left_glove.con = 100;

			left_glove.contimer = 0;
		}
	}
} else if (phase == 1) {
	if (!instance_exists(left_glove) || !instance_exists(right_glove)) {
		with (left_glove) {
			hit = 1;
			hp = 0;
			instance_destroy();
		}

		with (right_glove) {
			hit = 1;
			hp = 0;
			instance_destroy();
		}

		instance_destroy();
		exit;
	}

	if (left_glove.hp < 25) {
		phase++;
		con = -1;
	} else {
		if (con == -1) {
			if (left_glove.con == -1) {
				con = 0;
				contimer = 0;
				first_glove = left_glove;
			} else if (right_glove.con == -1) {
				con = 0;
				contimer = 0;
				first_glove = right_glove;
			}
		}

		if (con == 0) {
			var second_glove = (first_glove == left_glove) ? right_glove : left_glove;

			if (contimer == 15) {
				first_glove.con = 100;
				first_glove.contimer = 0;
			} else if (contimer >= 75 && second_glove.con == -1) {
				second_glove.con = 100;
				second_glove.contimer = 0;
				con = -1;
			}
		}

		var _hp = min(left_glove.hp, right_glove.hp);
		left_glove.hp = _hp;
		right_glove.hp = _hp;
	}
} else {
	if (!instance_exists(left_glove) || !instance_exists(right_glove)) {
		with (left_glove) {
			hit = 1;
			hp = 0;
			instance_destroy();
		}

		with (right_glove) {
			hit = 1;
			hp = 0;
			instance_destroy();
		}

		instance_destroy();
		exit;
	}

	if (con == -1) {
		if (left_glove.waiting == 2) {
			if (right_glove.waiting == 2) {
				con = 0;
				contimer = 0;
			}
		} else if (left_glove.con == -1) {
			if (left_glove.waiting == 0 && !left_glove.is_stunned) {
				left_glove.con = 110;
				left_glove.waiting = 1;
				left_glove.contimer = 0;
			}
		}

		if (right_glove.waiting == 2) {
			if (left_glove.waiting == 2) {
				con = 0;
				contimer = 0;
			}
		} else if (right_glove.con == -1) {
			if (right_glove.waiting == 0 && !right_glove.is_stunned) {
				right_glove.con = 110;
				right_glove.waiting = 1;
				right_glove.contimer = 0;
			}
		}
	}

	if (con == 0) {
		if (contimer >= 15 && !left_glove.is_stunned && !right_glove.is_stunned) {
			left_glove.con = 111;
			left_glove.contimer = 0;
			right_glove.con = 111;
			right_glove.contimer = 0;
			con = -2;
		}
	}

	if (left_glove.con != 150 && right_glove.con != 150) {
		var _hp = min(left_glove.hp, right_glove.hp);
		left_glove.hp = _hp;
		right_glove.hp = _hp;
	}
}
