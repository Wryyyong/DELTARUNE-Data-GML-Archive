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
windsprites_kris_ow_down = [3998, 2637];
windsprites_kris_ow_left = [2010, 3904];
windsprites_kris_ow_right = [7561, 2093];
windsprites_kris_ow_up = [7425, 7764];
windsprites_susie_ow_down = [6169, 2429];
windsprites_susie_ow_left = [6156, 7350];
windsprites_susie_ow_right = [8064, 5432];
windsprites_susie_ow_up = [3216, 7647];
windsprites_ralsei_ow_down = [3869, 5883];
windsprites_ralsei_ow_left = [4825, 7082];
windsprites_ralsei_ow_right = [3445, 5646];
windsprites_ralsei_ow_up = [1632, 8296];
windsprites_kris_walk_down = [7451, 4541];
windsprites_kris_walk_left = [4710, 3473];
windsprites_kris_walk_right = [6854, 7406];
windsprites_kris_walk_up = [2295, 5387];
windsprites_susie_walk_down = [6736, 5613];
windsprites_susie_walk_left = [7313, 6534];
windsprites_susie_walk_right = [4714, 1654];
windsprites_susie_walk_up = [6478, 6416];
windsprites_ralsei_walk_down = [5013, 8030];
windsprites_ralsei_walk_left = [2753, 6115];
windsprites_ralsei_walk_right = [1723, 6991];
windsprites_ralsei_walk_up = [1761, 6232];
windsprites_kris_climb = [3841, 2247, 6095, 5957];
windsprites_susie_climb = [7045, 3756, 5597, 2497];
windsprites_ralsei_climb = [1438, 7309, 6956, 2561];
windsprites_kris_plat = [2919, 5492, 7992, 7667];
windsprites_kris_plat_crouch = [3244, 5072, 2643, 7617];
windsprites_susie_plat = [5754, 6512, 2765, 1571];
windsprites_ralsei_plat = [5386, 5473, 3428, 7931];
