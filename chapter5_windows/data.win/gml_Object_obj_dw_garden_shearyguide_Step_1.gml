if (!updated_extflag) {
	if (scr_get_bitmask_value(global.flag[grass1flag], grass1bit, 1) == 1) {
		with (obj_starwalker_offswitch) {
			if (special_extflag == "")
				special_extflag = "scissor1";
		}

		updated_extflag = true;
	}
}

if (!early_init) {
	if (global.flag[1374] == 1) {
		cutscenecon = 9;

		with (bush_arrangement)
			instance_destroy();

		with (obj_solidblocksized_alt)
			instance_destroy();
	}

	if (scr_get_bitmask_value(global.flag[grass1flag], grass1bit, 1) == 1) {
		with (obj_waterable_flower_2x2) {
			if (starts_active && auto_regrow == -1 && x <= 1080) {
				startcon = 0;
				starts_active = false;
				con = 0;
			}
		}

		updated_extflag = true;

		with (obj_starwalker_offswitch) {
			if (special_extflag == "")
				special_extflag = "scissor1";
		}

		if (scr_flag_get_ext(1365, 8) == 1) {
			with (obj_scissor_flower_chaser_scissor) {
				var gm = scr_genmarker("scissor2");
				xstart = gm.x + 20;
				ystart = gm.y + 20;
				x = xstart;
				y = ystart;
				target_x = x;
				target_y = y;
				startdirection = 0;
			}
		}
	}

	early_init = 1;
}
