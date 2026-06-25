if (con == 0) {
	if (global.interact == 0) {
		if (scr_trigcheck("bounceback")) {
			con = 1;
			var waittime = 30;
			global.interact = 1;
			snd_play(snd_bomb, 0.7, 1.4);
			snd_play(snd_bomb, 0.7, 1.1);

			with (obj_caterpillarchara)
				follow = false;

			with (obj_mainchara) {
				ignoredepth = true;
				freeze = true;
				fun = true;
				var howfast = clamp(wspeed, 0, 6);
				hspeed = abs(howfast) * 2;
				scr_limitval_upper(id, "y", y, waittime);
				gravity = 1.5;
				show_debug_message_concat(howfast);
				vspeed = -howfast * 1.2;
				waittime = scr_returnwait_gravity(id, undefined, y);
			}

			timer = waittime + 4;
			swaytime = waittime * 4;
		}
	}
}

if (con == 1) {
	timer--;

	with (obj_mainchara)
		hspeed = lerp(hspeed, 0, 0.125);

	if (timer <= 0) {
		with (obj_mainchara) {
			ignoredepth = false;
			setxy(scr_even(x), scr_even(y));
			gravity = 0;
			vspeed = 0;
			hspeed = 0;
			friction = 0;
			fun = false;
			freeze = false;

			with (obj_limit_val) {
				if (target == other.id)
					instance_destroy();
			}
		}

		with (obj_caterpillarchara) {
			follow = true;
			scr_caterpillar_interpolate_old();
		}

		global.interact = 0;
		con = 0;
	}
}
