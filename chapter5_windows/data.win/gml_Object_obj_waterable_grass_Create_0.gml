event_inherited();
image_speed = 0;

if (palette == 0)
	sprite_index = spr_growgrass_pink;
else if (palette == 1)
	sprite_index = spr_growgrass_dark;
else if (palette == 2)
	sprite_index = spr_growgrass_darker;

is_targeted = false;
con = 0;
locked = false;
draw_highlight = false;

if (instance_exists(obj_dw_dogballoon))
	depth = layer_get_depth("TILES_Grass") - 1;

water = function(arg0) {
	if (!locked) {
		var last_con = clamp01(con);
		con = 1 - arg0;

		if (con != last_con) {
			if (!instance_exists(obj_dw_garden_wateringcan_aqua)) {
				snd_stop(snd_slurp);
				snd_play(snd_slurp, 0.8, 1.1);
			}

			if (instance_exists(obj_dw_dogballoon)) {
				snd_stop(snd_slurp);

				if (variable_instance_exists(id, "mysnd"))
					snd_stop(mysnd);

				mysnd = snd_play(snd_pombark, 0.8, random_range(0.6, 1.9));
			}

			if (arg0) {
				var anim = instance_create(x, y, obj_animation);

				with (anim) {
					if (other.palette == 0)
						sprite_index = spr_cutgrass_green;

					if (other.palette == 1)
						sprite_index = spr_cutgrass_dark;

					if (other.palette == 2)
						sprite_index = spr_cutgrass_darker;

					depth = other.depth - 1;
					scr_darksize();
				}

				var anim2 = instance_create(x, y, obj_animation);

				with (anim2) {
					sprite_index = spr_cutgrass_fx;
					depth = other.depth - 2;
					scr_darksize();
				}
			}

			if (solidblock != -4) {
				with (solidblock)
					x = -99999;
			}

			on_water();
		}
	}
};

get_cuttable = function() {
	draw_highlight = con > 0;
	return con > 0;
};

solidblock = -4;

if (necessary)
	solidblock = instance_create(x, y, obj_solidblocksized_alt);

if (regrow_timer > 0)
	con = 1;

auto_regrow_timer = 0;

get_waterable = function() {
	return con == 0;
};
