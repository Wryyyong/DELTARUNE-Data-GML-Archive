init = 0;
con = 0;
timer = 0;
wind_animation_timer = 0;
boost_timer = 0;
flip_timer = 0;
strength = 1;
severe = false;

boost_wind = function(arg0) {
	boost_timer = arg0;
	timer = 0;
	strength = 2;
	scr_vfx_windboost(winddirection);
};

flip_wind = function(arg0, arg1, arg2 = 0, arg3 = false) {
	with (obj_pinwheel_windspeed)
		boost_timer = 0;

	flip_timer = arg0;
	change_wind_direction(arg1, arg2, arg3);
	scr_vfx_windboost(winddirection);
};

update_wind_strength = function() {
	var strengthmult = 1;

	if (pinwheel_controlled) {
		var active = false;

		with (obj_pinwheel_held) {
			if (upright) {
				active = true;
				break;
			}
		}

		if (!active)
			strengthmult = 0;
	}

	if (winddirection == -1)
		strengthmult = 0;

	with (obj_plat_wind) {
		if (!controllerimmune)
			strength = strengthmult * other.strength;
	}
};

change_wind_direction = function(arg0, arg1, arg2 = false) {
	if (arg1 <= 0)
		arg1 = 1;

	var strengthmult = 1;

	if (pinwheel_controlled) {
		var active = false;

		with (obj_pinwheel_held) {
			if (upright) {
				active = true;
				break;
			}
		}

		if (!active)
			strengthmult = 0;
	}

	if (arg0 == -1)
		strengthmult = 0;

	winddirection = arg0;

	if (flag != -1 && !arg2) {
		global.flag[flag] = arg0 + 2;
		reference_direction = arg0;
	}

	with (obj_plat_wind) {
		if (!controllerimmune) {
			strength = strengthmult * other.strength;

			if (arg1 > 1)
				scr_lerpvar("winddirection", winddirection, arg0, arg1, 1, "inout");
			else
				winddirection = arg0;

			controllable = other.rising_section && arg0 == 90;
		}
	}
};

reference_direction = winddirection;
windsprites_kris_ow_down = [3989, 2635];
windsprites_kris_ow_left = [2008, 3895];
windsprites_kris_ow_right = [7547, 2091];
windsprites_kris_ow_up = [7411, 7750];
windsprites_susie_ow_down = [6157, 2427];
windsprites_susie_ow_left = [6144, 7336];
windsprites_susie_ow_right = [8049, 5420];
windsprites_susie_ow_up = [3210, 7633];
windsprites_ralsei_ow_down = [3860, 5871];
windsprites_ralsei_ow_left = [4815, 7070];
windsprites_ralsei_ow_right = [3439, 5634];
windsprites_ralsei_ow_up = [1630, 8281];
windsprites_kris_walk_down = [7437, 4531];
windsprites_kris_walk_left = [4700, 3467];
windsprites_kris_walk_right = [6842, 7392];
windsprites_kris_walk_up = [2293, 5375];
windsprites_susie_walk_down = [6724, 5601];
windsprites_susie_walk_left = [7299, 6522];
windsprites_susie_walk_right = [4704, 1652];
windsprites_susie_walk_up = [6466, 6404];
windsprites_ralsei_walk_down = [5002, 8015];
windsprites_ralsei_walk_left = [2751, 6103];
windsprites_ralsei_walk_right = [1721, 6979];
windsprites_ralsei_walk_up = [1759, 6220];
windsprites_kris_climb = [3832, 2245, 6083, 5945];
windsprites_susie_climb = [7033, 3747, 5585, 2495];
windsprites_ralsei_climb = [1437, 7295, 6944, 2559];
windsprites_kris_plat = [2917, 5480, 7977, 7653];
windsprites_kris_plat_crouch = [3238, 5061, 2641, 7603];
windsprites_susie_plat = [5742, 6500, 2763, 1569];
windsprites_ralsei_plat = [5374, 5461, 3422, 7916];
