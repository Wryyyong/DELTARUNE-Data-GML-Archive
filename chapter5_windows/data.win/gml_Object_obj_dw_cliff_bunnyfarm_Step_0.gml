scr_populatechars();

if (!init)
	init = 1;

if (!netskiInit) {
	netskiInit = true;

	if (global.flag[netskiFlag] == 0)
		hideStuff();
	else
		showStuff(false);
}

event_user(1);
event_user(5);

with (netski) {
	if (con == 0) {
		if (myint.myinteract == 3) {
			global.flag[other.netskiFlag] = 1;
			snd_play(snd_noise);
			snd_play_delay(snd_wing, 6, undefined, 1.2);
			con = 1;
			global.interact = 1;
			scr_animate_time(12);
			con = 1.5;

			with (mysolid)
				instance_destroy();

			with (myint)
				instance_destroy();
		}
	}

	if (con == 1.5) {
		if (image_index >= 4) {
			netsk = scr_marker_ext(x + 10 + 6, (y - 28) + 24, spr_bunnyfarm_netski, 1.5, 1.5, undefined, undefined, undefined, depth - 1);

			with (netsk) {
				depth = other.depth - 1;
				scr_lerpvar("image_xscale", image_xscale, 2, 2, 2, "out");
				scr_lerpvar("image_yscale", image_yscale, 2, 2, 2, "out");
				delay_function(function() {
					var targx = obj_mainchara.x + 6 + 14;
					var targy = (obj_mainchara.y - 14 - 26) + 28;
					var targdepth = obj_mainchara.depth - 1;
					scr_lerpvar("x", x, targx, 4, 1, "in");
					scr_lerpvar("y", y, targy, 4, 2, "out");
					scr_lerpvar("depth", depth, targdepth, 4, 2, "out");
				}, 1);
			}

			con = 1.6;
			scr_delay_var("con", 2, 5);
			scr_delay_var("x", room_width * 8, 2);
		}
	}

	if (con == 2) {
		timer++;

		if (timer == 1)
			snd_play(snd_item);

		if (timer >= 15 || button3_h()) {
			with (other)
				showStuff(true);

			snd_stop(snd_wing);
			snd_play(snd_wing);
			con = 3;

			with (scr_marker_ext(netsk.x - 80, netsk.y - 124, spr_poof, 2, 2, undefined, undefined, undefined, netsk.depth - 1)) {
				image_speed = 0.5;
				scr_doom(id, 16);
			}

			scr_doom(netsk, 4);
			global.interact = 0;
			global.facing = 0;
			instance_destroy();
		}
	}
}
