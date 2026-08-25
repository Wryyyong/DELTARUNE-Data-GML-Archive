init = 0;
scr_platswap_init();
scr_depth();
image_speed = 0;
slashes = 0;
siner = 0;
darker = 0;
enhanced = false;

if (scr_flag_get_ext(1399, 0, 2) == 2)
	image_index = 2;

enhance = function() {
	snd_play(snd_power);
	var xx = 0.5 * (bbox_left + bbox_right);
	var yy = (0.5 * (bbox_top + bbox_bottom)) + 20;
	scr_oflash();
	var col = 65535;
	alarm[11] = -1;
	scr_make_ripple(xx, yy, 40, col, 160, 2, 20, depth + 100, 0, 0, 0, 1, 1.5);

	for (i = 0; i < 6; i += 1) {
		var star = instance_create(xx + random_range(-80, 80), yy + random_range(-20, 20), obj_marker_fancy);

		with (star) {
			image_angle = random(360);
			depth = other.depth - 100;

			step_func = function() {
				image_angle -= 10;
				image_alpha -= 0.05;
			};

			image_xscale = 2;
			image_yscale = 2;
			image_alpha = 2;
			image_speed = 0.25;
			hspeed = random_range(-3, 3);
			vspeed = -1 - random(2);
			friction = 0.1;
			image_blend = col;
			sprite_index = spr_sparestar_anim;
		}
	}
};

recover = function() {
	image_index = 0;
	scr_shakeobj();
	alarm[11] = -1;

	with (obj_dw_garden_hopschef) {
		bread.smashed = false;
		bread.enhanced = false;
		bread.cake = false;
		alarm[10] = -1;
		alarm[11] = -1;
	}
};
