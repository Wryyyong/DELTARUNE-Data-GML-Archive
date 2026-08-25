if (con == 2 && !instance_exists(obj_cutscene_master)) {
	global.interact = 0;
	holding_huge_watering_can = true;
	mainchara_last_x = obj_mainchara.x;
	mainchara_last_y = obj_mainchara.y;
	watering_can_x = obj_mainchara.x;
	watering_can_y = obj_mainchara.y;
	con = 3;
} else if (con == 5 && !instance_exists(obj_cutscene_master)) {
	global.interact = 0;
	con = 0;
}

if (!holding_huge_watering_can) {
	scr_depth();
} else {
	depth = obj_mainchara.depth;
	obj_mainchara.visible = false;

	with (obj_caterpillarchara)
		visible = false;

	with (obj_mainchara) {
		if (place_meeting(other.mainchara_last_x, y, obj_solidenemy))
			y = other.mainchara_last_y;

		if (place_meeting(x, other.mainchara_last_y, obj_solidenemy))
			x = other.mainchara_last_x;
	}

	watering_can_x = obj_mainchara.x + 18;
	watering_can_y = obj_mainchara.y;
	can_water = false;

	if (!is_pouring) {
		if (global.facing == 0) {
		} else if (global.facing == 1) {
			can_xscale = 1;
		} else if (global.facing == 2) {
		} else {
			can_xscale = -1;
		}
	}

	reticle_visible = false;
	var can_water_real = false;
	var xx = watering_can_x + (220 * can_xscale);
	var yy = watering_can_y + 40;

	if (instance_exists(obj_dw_fcastle_foyer) && obj_dw_fcastle_foyer.sproutcon == 0) {
		can_water = true;
		var target = collision_rectangle(xx - 40, yy - 20, xx + 40, yy + 20, obj_waterable_trigger, false, true);

		with (obj_waterable_trigger) {
			if (abs(y - yy) <= 100)
				other.reticle_visible = true;
		}

		if (i_ex(target)) {
			reticle_x = target.x + (0.5 * target.sprite_width);
			reticle_y = target.y + (0.5 * target.sprite_height);
			can_water_real = true;
		}
	}

	if (con == 3) {
		if (instance_exists(obj_dw_bromide))
			can_water = false;

		if (global.menuno >= 0)
			can_water = false;

		if (instance_exists(obj_dialoguer))
			can_water = false;

		is_pouring = button1_h() && can_water;

		if (global.interact < 2) {
			if (is_pouring) {
				global.interact = 1;

				with (obj_dw_fcastle_foyer)
					on_water_sprout(can_water_real);
			} else {
				with (obj_dw_fcastle_foyer)
					on_water_stop();

				if (can_water)
					global.interact = 0;
			}
		}

		if (is_pouring) {
			var glasslist = ds_list_create();
			xx = watering_can_x + (220 * can_xscale);
			yy = watering_can_y + 40;
			collision_rectangle_list(xx - 80, yy - 40, xx + 80, yy + 40, obj_magicalglass, false, true, glasslist, false);

			for (var i = 0; i < ds_list_size(glasslist); i++) {
				with (ds_list_find_value(glasslist, i))
					image_alpha = 0.5;
			}

			ds_list_destroy(glasslist);

			if (instance_exists(obj_dw_fcastle_foyer) && instance_exists(obj_dw_fcastle_foyer.npc_green)) {
				if (collision_rectangle(xx - 40, yy - 20, xx + 40, yy + 20, obj_dw_fcastle_foyer.npc_green, false, true)) {
					with (obj_dw_fcastle_foyer)
						water_green();
				}
			}
		}
	}
}

with (reflection) {
	reflection_enabled = other.holding_huge_watering_can;
	x = other.watering_can_x - 130;
	y = other.watering_can_y + 60;
}
