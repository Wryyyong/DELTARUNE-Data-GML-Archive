con = 0;
init = 0;
timer = 0;
image_speed = 0.25;
timerlimit = 35;
pattern_index = 0;
targetlerp = 0;
sprite_index = spr_enemy_aqua_spin;
scr_plat_make_pauseable(id);

spawn_aqua_petals = function(arg0, arg1, arg2, arg3 = 1) {
	var _dir = 270 + irandom_range(-15, 15);
	var _len = irandom(50);

	with (instance_create(arg0 + lengthdir_x(_len, _dir), arg1 + 20 + lengthdir_y(_len * 0.5, _dir), obj_marker_fancy)) {
		sprite_index = spr_falling_petal;
		image_index = irandom(4);
		is = 0.125 * choose(1, 0.5, 0.75);
		image_blend = c_aqua;
		scr_darksize();
		depth = arg2 + choose(-1, 1);
		direction = _dir;
		fusuma = true;
		gravity_direction = 270;
		ys = random_range(0.15, 0.25) * arg3;
		image_xscale *= choose(1, -1);
		loops = true;
		timer = 0;

		step_func = function() {
			if (!global.pause_plat) {
				timer++;
				image_speed = is;
				vspeed -= ys;

				if (instance_exists(obj_plat_player))
					xstart += (obj_plat_player.hspeed * 0.95);

				x = xstart + (sin(timer * 0.12) * ((timer * 0.5) + 4) * image_xscale);
				hspeed = scr_approach(hspeed, 0, 0.05);
				image_alpha -= 0.016666666666666666;

				if (image_alpha <= 0)
					instance_destroy(id);
			} else {
				vspeed = 0;
				image_speed = 0;
			}
		};
	}
};
