if (global.flag[1308] == 0 && i_ex(obj_dw_garden_aquahole)) {
	global.flag[1308] = 1;
	obj_dw_garden_aquahole.con = 100;
	return obj_platswap.transition_timemax == 90;
} else {
	obj_platswap.transition_timemax = timer_max;
}

if (i_ex(obj_platswap) && obj_platswap.mode == 0) {
	wings = instance_create(x, y_plat, obj_marker);

	with (wings) {
		scr_darksize();
		sprite_index = spr_platswap_statue_wings;
		image_speed = 0;
		scr_platswap_lerp_in("image_index", 0, image_number, 3);
		scr_doom(self, obj_platswap.transition_timemax * 3);
		depth = other.depth - 1;
	}
}

var _petalwing = instance_create(x, y, obj_petalwing);
hit = 1;

with (object_index) {
	can_hit = 0;
	timer = timer_max;
	alarm[0] = 3;
}

with (obj_platswap) {
	event_user(0);
	_petalwing.fixate = prop_player;
}

with (_petalwing) {
	if (instance_exists(fixate)) {
		x = fixate.x;
		y = fixate.y;
	}

	in_use = 1;
	timerstart = 0;
	timer = timermax;
	audio_stop_sound(snd_grab);
	snd_play_pitch(snd_grab, 1.25);
	flash_white = flash_whitemax;
	scr_make_ripple(x, y, 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);
	var _petals = 10;

	for (var i = 0; i < _petals; i++) {
		petal[i] = instance_create_depth(x, y, depth, obj_petal);

		with (petal[i]) {
			owner = other.id;

			if (i >= 10) {
				scr_delay_var("dispersed", 1, 5 * (i - 10));
				direction = irandom(360);
				speed = 6;
				scr_doom(id, 90 + (5 * (i - 10)));
				scr_lerpvar("image_alpha", 2, 0, 90 + (5 * (i - 10)));
			}

			var _timex = 50 + irandom(20);
			var _timey = 50 + irandom(20);
			fx = (2 * pi) / _timex;
			fy = (2 * pi) / _timey;
			a = 0;
			scr_lerpvar("ay", 0, 60, obj_platswap.transition_timemax, 2, "out");
			scr_lerpvar("ax", 0, 60, obj_platswap.transition_timemax, 2, "out");
			t = 0 + lerp(0, _timex, i / 10);
			image_angle = irandom(360);
		}
	}
}

audio_stop_sound(snd_grab);
snd_play_pitch(snd_grab, 1.25);
scr_make_ripple(x, y, 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);
