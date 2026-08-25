if (!visible)
	exit;

if (!can_hit)
	exit;

if (floating)
	exit;

if (can_hit && other.object_index != asset_get_index("obj_plat_susieaxe_hbx")) {
	with (obj_plat_game) {
		paused = false;
		hitstop = 0;
	}

	with (obj_plat_player) {
		act_buffer = true;
		act_button_held = false;
	}

	obj_platswap.transition_timemax = timer_max;
	hit = 1;

	with (object_index) {
		can_hit = 0;
		timer = timer_max;
		alarm[0] = 30;
	}

	with (obj_platswap)
		event_user(0);

	audio_stop_sound(snd_grab);
	snd_play_pitch(snd_grab, 1.25);
	scr_make_ripple(x, y, 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);

	with (other)
		do_hbx_hit(-4);

	instance_destroy(obj_petalwing);
}
