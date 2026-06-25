layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
con = 0;
timer = 0;
init = 0;
PROGRESS_FLAG = 1859;
_OCTAVE_BIT = 0;
octavecon = scr_flag_get_ext(PROGRESS_FLAG, _OCTAVE_BIT);
octave_sequence = 0;

on_umbrella_hit = function(arg0) {
	if (octavecon == 0) {
		if (arg0.pitch == (octave_sequence + 1)) {
			octave_sequence++;

			if (octave_sequence == 5) {
				octavecon = 1;
				scr_flag_set_ext(PROGRESS_FLAG, _OCTAVE_BIT, 1);
				snd_play(snd_sparkle_glock);
				var gm = scr_genmarker("coins");

				repeat (10) {
					with (instance_create(random_range(gm.bbox_left, gm.bbox_right), gm.y, obj_plat_coin)) {
						physics = true;
						homing_on_player = false;
						vspeed = random_range(3, 9);
						hspeed = random_range(-2, 2);
						collect_cooldown = 10;
					}
				}

				snd_play(snd_creepylaugh);

				with (obj_plat_umbrellaplatform) {
					if (y > 2680) {
						con = 0.5;
						timer = 0;
					}
				}
			}
		} else {
			octave_sequence = 0;

			if (arg0.pitch == 1)
				octave_sequence = 1;
		}
	}
};
