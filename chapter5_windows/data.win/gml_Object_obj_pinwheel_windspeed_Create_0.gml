enum UnknownEnum {
	Value_0
}

scr_plat_set_depth_offset(40);
scr_plat_set_group(UnknownEnum.Value_0, true);
scr_platswap_init(self, 2);
boostdir = -1;

boost_left = function() {
	boostdir = -1;
	scr_plat_susie_attack_fast(self, true);

	with (obj_plat_player) {
		if (dashing) {
			dashing = false;
			dashing_end = 15;
			snd_play(snd_wing);
		}
	}
};

boost_right = function() {
	boostdir = 1;
	scr_plat_susie_attack_fast(self, true);

	with (obj_plat_player) {
		if (dashing) {
			dashing = false;
			dashing_end = 15;
			snd_play(snd_wing);
		}
	}
};

act_l = scr_configure_platmode_act(boost_right, "su", stringsetloc("Spin Right", "obj_pinwheel_windspeed_slash_Create_0_gml_19_0"), stringsetloc("Lemme spin it to the right.", "obj_pinwheel_windspeed_slash_Create_0_gml_20_0"));
act_r = scr_configure_platmode_act(boost_left, "su", stringsetloc("Spin Left", "obj_pinwheel_windspeed_slash_Create_0_gml_23_0"), stringsetloc("Lemme spin it to the left.", "obj_pinwheel_windspeed_slash_Create_0_gml_24_0"));
y_ow = ystart;
y_plat = 0;
stem_x = xstart;
stem_y = y_ow;

if (targetdirection == 1)
	act_l.blocked = true;

if (targetdirection == -1)
	act_r.blocked = true;

linger_speed = 0;
windloop_sound = -4;
boosting_up = false;
boost_timer = 0;
stem_bend_level = 0;
stem_bend_direction = 1;
emitter = audio_emitter_create();
emitter_pan = 0;
audio_emitter_falloff(emitter, 100, 300, 1);
head_offsets = [[0, -74], [5, -73], [20, -66], [36, -54], [38, -52]];
head_offsets_up = [[0, -74], [0, -91], [0, -112], [0, -116]];
