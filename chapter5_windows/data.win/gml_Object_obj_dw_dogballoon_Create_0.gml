con = 0;
timer = 0;
init = 0;
siner = 0;
roomphase = 0;
scr_musicer("dog_balloon.ogg", undefined, undefined, undefined, 30);
scr_setparty(0);
turnofflayers("CUT");
turnofflayers("DEBUG");
global.flag[1872] = 1;
prog = -1;
solved = false;

docheck = function(arg0) {
	if (solved)
		exit;

	if (prog == -1) {
		prog = arg0;

		with (fl[arg0])
			activate();
	} else {
		var nextkey = scr_wrap(prog + 1, 0, 5);

		if (arg0 == nextkey) {
			with (fl[arg0])
				activate();

			prog = arg0;
			var dowin = true;

			for (var i = 0; i < 6; i++) {
				if (fl[i].active == false) {
					dowin = false;
					break;
				}
			}

			if (dowin) {
				global.interact = 1;
				con = 10;
				solved = true;
				snd_play(snd_won);

				for (var i = 0; i < 6; i++) {
					with (fl[i]) {
						with (mytrig)
							myinteract = 0;

						solved = true;
					}
				}
			}
		} else {
			prog = -1;
			snd_play(snd_error);

			for (var i = 0; i < 6; i++)
				fl[i].deactivate();
		}
	}
};

fl = [];
fl[0] = scr_marker_fromasset(findsprite(spr_dog_balloon_flower, "DEBUG_ASSETS", #FFA814, undefined), undefined, 1, 1);
fl[1] = scr_marker_fromasset(findsprite(spr_dog_balloon_flower, "DEBUG_ASSETS", #E7FF7C, undefined), undefined, 1, 1);
fl[2] = scr_marker_fromasset(findsprite(spr_dog_balloon_flower, "DEBUG_ASSETS", #A551FF, undefined), undefined, 1, 1);
fl[3] = scr_marker_fromasset(findsprite(spr_dog_balloon_flower, "DEBUG_ASSETS", #FF2EFF, undefined), undefined, 1, 1);
fl[4] = scr_marker_fromasset(findsprite(spr_dog_balloon_flower, "DEBUG_ASSETS", #6DFFC7, undefined), undefined, 1, 1);
fl[5] = scr_marker_fromasset(findsprite(spr_dog_balloon_flower, "DEBUG_ASSETS", #FF21FF, undefined), undefined, 1, 1);

for (var i = 0; i < 6; i++) {
	with (fl[i]) {
		image_blend = c_white;
		active = false;
		mytrig = instance_create(x - 17, y - 2, obj_trigger_interact);
		entry = i;
		watered = 0;
		solved = false;

		activate = function() {
			active = true;
			snd_play(snd_noise);
		};

		deactivate = function() {
			if (active)
				active = false;
		};

		with (mytrig)
			scr_sizeexact(62, 40);

		step_func = function() {
			watered--;

			if (!active) {
				if (mytrig.myinteract == 3) {
					mytrig.myinteract = 0;

					with (obj_dw_dogballoon)
						docheck(other.entry);
				}
			} else if (solved) {
				if (mytrig.myinteract == 3) {
					mytrig.myinteract = 4;
					global.interact = 1;
					scr_speaker("no_name");
					msgsetloc(0, "* (It's a garden.)/%", "obj_dw_dogballoon_slash_Create_0_gml_134_0");

					if (watered) {
						scr_speaker("no_name");
						msgsetloc(0, "* (It's covered in parmaseam chease)/%", "obj_dw_dogballoon_slash_Create_0_gml_139_0");
					}

					d_make();
				}

				if (mytrig.myinteract == 4 && !d_ex()) {
					mytrig.myinteract = 0;
					global.interact = 0;
				}
			}
		};

		draw_func = function() {
			draw_self();

			if (!active) {
				var memalp = image_alpha;
				image_alpha = 0.5;
				gpu_set_fog(true, c_black, 0, 0);
				draw_self();
				gpu_set_fog(true, c_white, 0, 0);
				image_alpha = 0.25;
				draw_self();
				gpu_set_fog(false, c_white, 0, 0);
				image_alpha = memalp;
			}
		};
	}
}

pedmarker = -4;
watermarker = -4;
barkregion = scr_marker_fromasset(findsprite(spr_debug_40x40_dotted, "DEBUG_ASSETS"), undefined, undefined, 1);

with (barkregion) {
	visible = false;

	step_func = function() {
		if (place_meeting(x, y, obj_mainchara)) {
			with (obj_mainchara) {
				if (!variable_instance_exists(id, "dogstepped"))
					dogstepped = 0;

				if ((image_index == 1 && dogstepped == 0) || (image_index == 3 && dogstepped == 0)) {
					var pitch = random_range(1.5, 1.8);

					if (image_index == 3)
						pitch = random_range(1.1, 1.4);

					snd_play(snd_pombark, 0.5, pitch);
					dogstepped = 1;
				}

				if (image_index == 0 || image_index == 2)
					dogstepped = 0;
			}
		}
	};
}
