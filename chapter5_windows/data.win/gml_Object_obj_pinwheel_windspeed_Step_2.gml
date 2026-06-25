if (global.pause_plat)
	exit;

boost_timer--;
x = xstart;
y = lerp(y_ow, y_plat + (sprite_height * 0.9), array_get(scr_platswap_yscale(), 0));
stem_y = y;
var sbd = stem_bend_direction;

if (boost_timer > (boost_duration + 8))
	sbd = -sbd;

var offset = head_offsets[stem_bend_level];

if (boosting_up && stem_bend_level > 0)
	offset = head_offsets_up[stem_bend_level - 1];

x += (offset[0] * image_xscale * sbd);
y += (offset[1] * image_yscale);

if (boost_timer > 0) {
	linger_speed = 1;

	if (boost_timer > (boost_duration + 11))
		stem_bend_level = 2;

	if (boost_timer > (boost_duration + 10))
		stem_bend_level = 1;

	if (boost_timer > (boost_duration + 9))
		stem_bend_level = 0;

	if (boost_timer > (boost_duration + 6) || boost_timer <= 4)
		stem_bend_level = 1;
	else if (boost_timer > (boost_duration + 4) || boost_timer <= 8)
		stem_bend_level = 2;
	else if (boost_timer > boost_duration)
		stem_bend_level = 4;
	else
		stem_bend_level = 3 + (floor(boost_timer / 2) % 2);
} else {
	linger_speed = max(linger_speed - 0.02, 0);
	stem_bend_level = 0;
}

if (i_ex(obj_plat_windcontroller_new)) {
	if (obj_plat_windcontroller_new.winddirection < 90 || obj_plat_windcontroller_new.winddirection > 270)
		image_angle -= (0.5 + (linger_speed * 12));
	else
		image_angle += (0.5 + (linger_speed * 12));
}

if (windloop_sound != -4) {
	snd_volume(windloop_sound, (sin(boost_timer * 0.01) * 0.1) + 0.2, 0);
	snd_pitch(windloop_sound, lerp(2.5, 1.5, (sin(boost_timer * 0.008) * 0.5) + 0.5));
}

if (windloop_sound != -4 && boost_timer <= 0) {
	snd_volume(windloop_sound, 0, 30);
	scr_script_delayed(snd_stop, 30, windloop_sound);
	windloop_sound = -4;
}

emitter_pan = scr_approach(emitter_pan, stem_bend_direction, 0.1);
audio_emitter_position(emitter, camerax() + 320 + (1212500 * emitter_pan), cameray() + 240, 0);
audio_listener_position(camerax() + 320, cameray() + 240, 0);
act_l.blocked = act_l.blocked || boosting_up;
act_r.blocked = act_r.blocked || boosting_up;
debug_print_persistent(string(id), "L:" + string(act_l.blocked));
debug_print_persistent(string(id) + "r", "R:" + string(act_r.blocked));
