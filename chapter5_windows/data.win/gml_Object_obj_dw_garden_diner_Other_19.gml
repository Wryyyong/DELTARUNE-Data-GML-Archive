with (greennpc) {
	if (myinteract == 3 && canwave) {
		canwave = false;
		myinteract = 4;

		var endseq = function() {
			with (marker) {
				sprite_index = spr_enemy_green_walk;
				image_index = 0;
				image_speed = 0;
			}

			canwave = true;
			myinteract = 0;
		};

		with (marker) {
			sprite_index = spr_enemy_green_wave;

			var wl = function() {
				snd_play(snd_xylophone_blink, undefined, 1.375);
				image_index = 1;
			};

			var wr = function() {
				snd_play(snd_xylophone_blink, undefined, 1);
				image_index = 0;
			};

			wl();
			delay_function(wr, 8);
			delay_function(wl, 16);
			delay_function(wr, 24);

			with (other)
				delay_function(endseq, 32);
		}
	}
}

with (register) {
	if (myinteract == 3) {
		global.interact = 1;

		if (other.registercheck == 0) {
			scr_speaker("no_name");
			msgsetloc(0, "* (You looked inside the register...)/", "obj_dw_garden_diner_slash_Other_19_gml_58_0");
			msgnextloc("* (You found \\cY1 Flowery Dollar\\cW.)/%", "obj_dw_garden_diner_slash_Other_19_gml_59_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* (The register was cleaned out.)/%", "obj_dw_garden_diner_slash_Other_19_gml_64_0");
		}

		d_make();
		myinteract = 999;
		talked++;
	}

	if (myinteract == 999 && !d_ex()) {
		if (talked == 1) {
			with (obj_dw_garden_diner) {
				if (registercheck == 0) {
					snd_play(snd_item);
					global.flag[1411]++;
					registercheck = 1;
					updateflags();
				}
			}
		}

		myinteract = 0;
		global.interact = 0;
	}
}

with (npc_floradinn) {
	if (myinteract == 3) {
		global.interact = 1;

		if (talked == 0) {
			scr_speaker("no_name");
			msgsetloc(0, "* Two eggs over easy^1! Two eggs over medium^1! Two eggs over hard!/", "obj_dw_garden_diner_slash_Other_19_gml_100_0");
			msgnextloc("* Two eggs over Very Hard^1. Two eggs over Expert Mode./", "obj_dw_garden_diner_slash_Other_19_gml_101_0");
			msgnextloc("* Two eggs over..^1. ha ha ha..^1. \"LUNATIC\".../%", "obj_dw_garden_diner_slash_Other_19_gml_102_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* Two eggs over..^1. \"PHANTASM\".../%", "obj_dw_garden_diner_slash_Other_19_gml_107_0");
		}

		myinteract = 4;
		d_make();
		talked++;
	}

	if (myinteract > 3 && d_ex()) {
		var trig = 0;

		if (!i_ex(obj_writer))
			trig = 1;

		with (obj_writer) {
			if (halt)
				trig = 1;
		}

		if (!trig)
			marker.image_index += 0.25;
	}

	if (myinteract == 4 && !d_ex()) {
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

with (npc_floradinn2) {
	if (myinteract == 3) {
		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* I'm making sure no one goes to the NORTH!/%", "obj_dw_garden_diner_slash_Other_19_gml_138_0");

		if (talked) {
			scr_speaker("no_name");
			msgsetloc(0, "* I realize now this may not be the optimal position^1. Oh well!/%", "obj_dw_garden_diner_slash_Other_19_gml_142_0");
		}

		myinteract = 4;
		d_make();
		talked++;
	}

	if (myinteract > 3 && d_ex()) {
		var trig = 0;

		if (!i_ex(obj_writer))
			trig = 1;

		with (obj_writer) {
			if (halt) {
				trig = 1;
				other.marker.image_index = 0;
			}
		}

		if (!trig)
			marker.image_index += 0.25;
	}

	if (myinteract == 4 && !d_ex()) {
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

with (sodafountain) {
	if (myinteract == 3) {
		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* (It's a soda fountain^1. But it only has aloe jelly juice.)/%", "obj_dw_garden_diner_slash_Other_19_gml_176_0");
		d_make();
		myinteract = 999;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}

wallpieschecktext = function() {
	scr_speaker("no_name");
	msgsetloc(0, "* (It's a pie wall^1. Seems like there's a slice of buttercup pie...)/%", "obj_dw_garden_diner_slash_Other_19_gml_191_0");
};

with (twowallpies) {
	if (myinteract == 3) {
		global.interact = 1;
		other.wallpieschecktext();
		d_make();
		myinteract = 999;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}

with (fourwallpies) {
	if (myinteract == 3) {
		global.interact = 1;
		other.wallpieschecktext();
		d_make();
		myinteract = 999;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}

with (panrack) {
	if (myinteract == 3) {
		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* (It's a window to the kitchen..^1. there is no kitchen though.)/%", "obj_dw_garden_diner_slash_Other_19_gml_237_0");
		d_make();
		myinteract = 999;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}
