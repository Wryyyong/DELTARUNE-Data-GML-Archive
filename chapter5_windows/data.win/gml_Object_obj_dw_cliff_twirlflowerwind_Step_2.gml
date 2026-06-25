if (!init) {
	init = 1;
	var lowdepth = 0;

	with (obj_plat_twirlflower)
		lowdepth = max(lowdepth, depth);

	with (obj_plat_twirlflower) {
		startdepth = lowdepth;
		depth = lerp(lowdepth, startdepth + 1000, blockedlerp);
		hook.depth = depth - 1;
	}
}

if (scr_trigcheck_ext("plot_update", 910))
	global.plot = max(328, global.plot);

if (global.plot < 328) {
	with (obj_plat_vinehook) {
		if (vine_loops == 5 && hook.ralsei_ready)
			global.plot = max(328, global.plot);
	}
}

if (global.plot >= 328) {
	if (vinestate == 0) {
		if (scr_trigcheck_ext("vinebottom", 910)) {
			with (obj_plat_vinehook) {
				if (vine_loops == 5) {
					y_offset_target = 1;
					y_offset = 280;
					other.vinestate = 1;
				}
			}
		}
	} else if (vinestate == 1) {
		with (obj_plat_vinehook) {
			if (vine_loops == 5) {
				if (hook.ralsei_ready) {
					var is_standing = false;

					with (obj_plat_follower) {
						if (scr_plat_standing_on("kr", platform)) {
							is_standing = true;
							break;
						}
					}

					if (is_standing) {
						y_offset_target = 0;
						other.vinestate = 0;
					}
				}
			}
		}

		if (scr_trigcheck_ext("vinetop", 910) || !instance_exists(obj_plat_player)) {
			with (obj_plat_vinehook) {
				if (vine_loops == 5) {
					y_offset_target = 0;
					other.vinestate = 0;
				}
			}
		}
	}
}
