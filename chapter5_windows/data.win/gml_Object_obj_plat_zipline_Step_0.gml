if (instance_exists(chain)) {
	if (!global.pause_plat) {
		if (con == 0) {
			var weighed_down = false;

			if (chain.ralsei_ready) {
				with (obj_plat_follower) {
					if (is_platform_mode)
						weighed_down = scr_plat_standing_on("kr", platform);
				}
			}

			if (weighed_down) {
				con = 1;
				spd = 2;
				scr_lerpvar_instance(chain, "y", y, y + 12, 5, 1, "in");
				snd_play(snd_dooropen, 1, 1.3);
			} else if (chain.x == chain.xstart && !recovering) {
				if (chain.y > y) {
					recovering = true;
					scr_lerpvar_instance(chain, "y", y + 12, y, 5, 1, "in");
				} else if (chain.y < y) {
					chain.y = y;
				}
			}
		}

		if (con == 1 && !chain.ralsei_ready) {
			con = 0;
			spd = 0;
			recovering = false;
		}

		if (con == 1)
			chain_lerp = 1;
		else
			chain_lerp = -1;

		if (chain_lerp != last_chain_lerp)
			spd = -spd;

		var ratiox = abs(image_xscale / image_yscale);
		var ratioy = 1 / ratiox;
		var startx = x;
		var starty = y;
		var cx = chain.x;
		var targetx = chain.xstart;
		var targety = y;

		if (chain_lerp > 0) {
			targetx = scr_approach(x, x + sprite_width, 20);
			targety = y;
			startx = chain.xstart;
			starty = y;
		}

		spd = scr_approach(spd, 9 - (3 * chain_lerp), 0.4 - (0.2 * chain_lerp));
		chain.x = clamp(scr_approach(chain.x, targetx, spd), min(startx, targetx), max(startx, targetx));

		if (!no_slope)
			chain.y = clamp(scr_approach(chain.y, targety, ratioy * spd), min(starty, targety), max(starty, targety));

		if (chain.x == targetx && cx != targetx) {
			if (chain.ralsei_ready)
				snd_play(snd_dooropen, 1, 1.3);
		}

		can_reset = true;
	}

	with (chain) {
		if (x == xstart) {
			with (_act)
				activetimer = 999;
		}

		if (!global.pause_plat)
			depth = other.depth - 1;

		newx = x;
		newy = y + 60;
		hang_xoffset = 20;
		hang_yoffset = 74;
		active = other.x == other.xstart || ralsei_ready;
	}
} else {
	spd = 0;
}

last_chain_lerp = chain_lerp;
