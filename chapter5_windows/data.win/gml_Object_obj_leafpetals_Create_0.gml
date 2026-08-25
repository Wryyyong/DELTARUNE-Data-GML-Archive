animation_length = 4;

if (!zen_mode & !pink_mode)
	depth = 10000;

if (red_mode)
	depth = 16045000;

if (flowery_mode) {
	depth = 16045000;
	image_blend = #40334A;
}

if (pink_mode)
	image_alpha = 0.5;

xx = 0;
yy = 0;
surf_confetti = [-1, -1, -1, -1];
confetti_random = [];
timer = 0;
spd_multiplier = 1;

randomize_confetti = function() {
	if (zen_mode) {
		for (var c = 0; c < confetti_amount; c++) {
			flip = (c % 2) * -1;
			confetti_random[c] = [choose(7934, 7934, 7934), irandom(2), random(24) * flip, random(17) * flip];
		}
	} else if (red_mode) {
		for (var c = 0; c < confetti_amount; c++) {
			flip = (c % 2) * -1;
			confetti_random[c] = [choose(2058, 2058, 2058), irandom(2), random(24) * flip, random(17) * flip];
		}
	} else {
		for (var c = 0; c < confetti_amount; c++) {
			flip = (c % 2) * -1;
			confetti_random[c] = [choose(4969, 6986, 586), irandom(2), random(24) * flip, random(17) * flip];
		}
	}
};

randomize_confetti();

generate_confetti_surfaces = function() {
	for (var i = 0; i < animation_length; i++) {
		if (!surface_exists(surf_confetti[i])) {
			surf_confetti[i] = surface_create(320, 240);
			var _sqrt = sqrt(confetti_amount);
			var _xsep = 320 / _sqrt;
			var _ysep = 240 / _sqrt;
			surface_set_target(surf_confetti[i]);
			draw_clear_alpha(c_black, 0);

			for (j = 0; j < confetti_amount; j++) {
				var _xx = clamp((_xsep * (j % _sqrt)) + confetti_random[j][2], 0, 305);
				var _yy = clamp((_ysep * (j div _sqrt)) + ((j % _sqrt) * 12) + confetti_random[j][3], 0, 225);
				draw_sprite(confetti_random[j][0], confetti_random[j][1] + i, _xx, _yy);
			}

			surface_reset_target();
		}
	}
};
