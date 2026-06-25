with (other)
	do_hbx_hit(-4);

if (scr_onscreen(self)) {
	audio_stop_sound(snd_punchweak);
	snd_play_pitch(snd_punchweak, 1.1);
}

var _y = (bbox_bottom + bbox_top) / 2;

with (instance_create_depth(x, _y, depth, obj_plat_vfx)) {
	sprite_index = spr_hit_vfx;
	image_speed = 1;
}

repeat (5) {
	var _dir = 90 + irandom_range(-15, 15);
	var _len = irandom(50);

	with (instance_create(x + lengthdir_x(_len, _dir) + random_range(-20, 20), (y - 20) + lengthdir_y(_len * 0.5, _dir), obj_marker_fancy)) {
		sprite_index = spr_falling_petal;
		image_index = irandom(4);
		is = 0.125 * choose(1, 0.5, 0.75);
		image_blend = other.is_yellow ? c_yellow : c_blue;
		scr_darksize();
		depth = other.depth + choose(-1, 1);
		direction = _dir;
		gravity_direction = 270;
		ys = random_range(0.15, 0.25) * 0.5;
		vs = random_range(-3, -4);
		hs = random_range(-5, 5);
		image_xscale *= choose(1, -1);
		scr_lerpvar("image_alpha", 1, 0, 90);
		scr_doom(self, 90);
		timer = 0;

		step_func = function() {
			if (!global.pause_plat) {
				timer++;
				image_speed = is;
				vs += ys;
				vspeed = vs;
				hspeed = max(0, 1 - (0.05 * timer)) * hs;
			} else {
				vspeed = 0;
				hspeed = 0;
				image_speed = 0;
			}
		};
	}
}

if (has_coin)
	scr_plat_makecoins(x, _y - 20, has_coin, 90, 15, 3, 1);

if (!is_yellow) {
	if (global.flag[1454] < 10)
		global.flag[1886] = 1;

	with (obj_plat_enm_yellow_miniboss)
		on_flower_ruined();
}

instance_destroy();
