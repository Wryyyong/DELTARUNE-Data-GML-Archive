if (!init) {
	for (var i = 0; i < 8; i++)
		player_movement_history[i] = [obj_mainchara.x, obj_mainchara.y];

	init = 1;

	with (obj_treasure_fox) {
		with (instance_create(x, y, obj_dw_garden_secretfox)) {
			assign_target(other);
			canshowtail = false;
		}
	}

	if (global.flag[1868] == 1) {
		with (obj_held_mushroom) {
			if (!summon_the_sun)
				instance_destroy();
		}
	}
}

player_speedx_average = 0;
player_speedy_average = 0;

for (var i = 7; i > 0; i--) {
	player_speedx_average += (player_movement_history[i - 1][0] - player_movement_history[i][0]);
	player_speedy_average += (player_movement_history[i - 1][1] - player_movement_history[i][1]);
	array_set(player_movement_history, i, player_movement_history[i - 1]);
}

player_speedx_average += (obj_mainchara.x - player_movement_history[0][0]);
player_speedy_average += (obj_mainchara.y - player_movement_history[0][1]);
array_set(player_movement_history, 0, [obj_mainchara.x, obj_mainchara.y]);
player_speedx_average /= 8;
player_speedy_average /= 8;

with (obj_dw_garden_physicsshroom) {
	if (state == 1 && image_xscale >= 1 && place_meeting(x, y, obj_mainchara)) {
		hspeed = other.player_speedx_average * 1.1;
		vspeed = other.player_speedy_average * 1.1;
		fakeyspeed = -2;
		fakeheight = 0;
		state = 0;
	}
}

var _dark = dark;
var _gl = green_layer;
var _gl_wall = green_layer_wall;

with (obj_dw_garden_secretfox) {
	with (obj_parallax_cliffs) {
		if (other.fromsun_visible || other.con == 2) {
			if (_dark.image_alpha == 0) {
				layer_set_visible(_gl, false);
				layer_set_visible(_gl_wall, false);

				with (obj_sunshadows) {
					sunlight_alpha = 0;
					alpha_shadowblend = 0;
				}

				_dark.image_alpha = 0.3;
			}
		} else if (_dark.image_alpha > 0) {
			layer_set_visible(_gl, true);
			layer_set_visible(_gl_wall, true);

			with (obj_sunshadows) {
				sunlight_alpha = 1;
				alpha_shadowblend = 0.7;
			}

			_dark.image_alpha = 0;
		}
	}
}
