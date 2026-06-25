animtimer = 0;
wingtimer = 0;
con = 0;
chasetimer = -1;
init = 0;
colors = [];
wave_index = 0;
total_waves = array_length(enemy_wave_extflags);
lastmusic = "";
lastmusicpos = 0;
hostile = true;
depth = 50000;
background = -4;

endcombat = function() {
	if (con == 0 || con == 3)
		exit;

	con = 3;
	snd_play(snd_feather_get);

	with (obj_plat_camera) {
		if (cutscene == 1) {
			scr_delay_var("cutscene", 0, 30);
			scr_delay_var("lerptime_h", 0, 30);
			scr_delay_var("lerptime_v", 0, 30);
			scr_plat_barrier_disable();
		}
	}

	with (background)
		destroy = 1;

	if (stop_music) {
		snd_free(global.currentsong[0]);

		if (lastmusic != "") {
			global.currentsong[0] = snd_init(lastmusic);
			global.currentsong[1] = mus_loop(global.currentsong[0]);
			audio_sound_set_track_position(global.currentsong[1], lastmusicpos);
			mus_volume(global.currentsong[1], 0, 0);
			mus_volume(global.currentsong[1], 1, 30);
		}
	}

	scr_script_delayed(function() {
		with (obj_platswap_statue)
			can_hit = 1;
	}, 30);

	if (victoryflag > 0)
		scr_flag_set_ext(victoryflag, victoryflagbit, 1);

	on_beaten(false);
};

on_beaten = function(arg0) {
};

shatter = function() {
	snd_play_delay(snd_stardrop, 1, 1, 1);
	snd_play_delay(snd_tensionhorn, 11, 1, 1);
	snd_play_delay(snd_tensionhorn, 21, 1, 1.1);
	background = instance_create(camerax(), cameray(), obj_battleback);
	background.depth = 1900000;

	if (battleback_behind_fusuma) {
		with (obj_plat_fusuma_mask)
			other.background.depth = depth + 1000;
	}

	var name = "";

	with (obj_astream) {
		if (mystream == global.currentsong[0])
			name = songname;
	}

	if (stop_music) {
		lastmusic = string_trim_start(name, ["mus/"]);
		lastmusicpos = audio_sound_get_track_position(global.currentsong[1]);
		snd_free(global.currentsong[0]);
		global.currentsong[0] = snd_init("battle.ogg");
		global.currentsong[1] = mus_loop(global.currentsong[0]);
		mus_volume(global.currentsong[1], 0, 0);
		scr_script_delayed(mus_volume, 30, global.currentsong[1], 1, 30);
	}

	with (obj_platswap_statue)
		can_hit = 0;

	scr_plat_vfx(3352);

	for (var i = 0; i < 360; i += 30) {
		with (instance_create(x, y, obj_animation)) {
			sprite_index = spr_vfx_twinkle;
			image_speed = 0.25;
			friction = 0.9;
			gravity = random_range(0.2, 0.5);
			scr_darksize();
			direction = i;
			speed = 24;
		}
	}

	var cols = array_length(colors);
	var ii = 0;

	with (instance_create_depth(x, y, depth - 1, obj_flowerdie)) {
		speed = 8;
		amount = 16;
		colored = true;
		image_blend = other.colors[ii % cols];
	}
};
