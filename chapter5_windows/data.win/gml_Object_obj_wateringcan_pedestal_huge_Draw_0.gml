draw_self();
var yoff = 0;

if (holding_huge_watering_can) {
	if ((obj_mainchara.image_index % 2) == 1)
		yoff = 2;

	var targx = watering_can_x;
	var targy = watering_can_y;
	var sprkr = 7278;
	var sprsu = 809;
	var sprra = 2805;

	if (is_pouring) {
		if (can_xscale == 1) {
			sprkr = 3082;
			sprsu = 8339;
			sprra = 8273;
		} else {
			sprkr = 7278;
			sprsu = 5201;
			sprra = 864;
		}

		yoff = 14;
		draw_sprite_ext(sprkr, 0, targx - 18, targy, 2, 2, 0, c_white, 1);
		draw_sprite_ext(sprsu, 1.5 + (0.5 * can_xscale), targx - 18 - 40, targy - 14, 2, 2, 0, c_white, 1);
		draw_sprite_ext(sprra, 1.5 - (0.5 * can_xscale), (targx - 18) + 40, targy - 12, 2, 2, 0, c_white, 1);
	} else {
		is_pouring = false;

		if (global.facing == 0) {
			sprkr = 1252;
			sprsu = 7324;
			sprra = 6854;
		} else if (global.facing == 1) {
			sprkr = 3082;
			sprsu = 7945;
			sprra = 1813;
		} else if (global.facing == 2) {
			sprkr = 1070;
			sprsu = 7657;
			sprra = 1336;
		}

		draw_sprite_ext(sprkr, obj_mainchara.image_index, targx - 18, targy, 2, 2, 0, c_white, 1);
		draw_sprite_ext(sprsu, obj_mainchara.image_index, targx - 18 - 40, targy - 14, 2, 2, 0, c_white, 1);
		draw_sprite_ext(sprra, obj_mainchara.image_index, (targx - 18) + 40, targy - 12, 2, 2, 0, c_white, 1);
	}
}

if (!watering_can_gone)
	draw_sprite_ext(spr_wateringcan_huge, is_pouring == 1, watering_can_x, watering_can_y + yoff + 12, 2 * can_xscale, 2, 0, c_white, 1);

if (can_water) {
	if (is_pouring) {
		draw_sprite_ext(spr_wateringcanspray_big_alt, current_time / 100, watering_can_x + (60 * can_xscale), watering_can_y - 16, 2 * can_xscale, 2, 0, c_white, 1);
	} else if (reticle_visible) {
		var rx = reticle_x - 40;
		var ry = reticle_y - 10;
		var rx2 = reticle_x + 40;
		var ry2 = reticle_y + 30;
		draw_sprite_part(spr_watering_reticle, 0, 0, 0, 9, 9, rx, ry);
		draw_sprite_part(spr_watering_reticle, 0, 31, 0, 9, 9, rx2 - 8, ry);
		draw_sprite_part(spr_watering_reticle, 0, 31, 31, 9, 9, rx2 - 8, ry2 - 8);
		draw_sprite_part(spr_watering_reticle, 0, 0, 31, 9, 9, rx, ry2 - 8);
	}
}
