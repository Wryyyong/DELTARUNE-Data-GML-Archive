hitbox = instance_create(x, y + 40, obj_solidblocksized);
hitbox.image_xscale = 3;
hitbox.image_yscale = 1;
image_xscale = 2;
image_yscale = 2;
scr_depth();
init = false;
con = 0;
timer = 0;
holding_huge_watering_can = false;
watering_can_gone = false;
watering_can_x = x + (0.5 * sprite_width);
watering_can_y = y + 6;
can_xscale = 1;
is_pouring = false;
mainchara_last_x = x;
mainchara_last_y = y;
watercan_bounce = 0;
lastx = 0;
targetx = 0;
targety = 0;
can_water = false;
reticle_x = 0;
reticle_y = 0;
reflection = instance_create(x, y, obj_reflection);

with (reflection) {
	pedestal = other.id;
	y_offset = -10;
	sprite_index = spr_pxwhite;
	image_xscale = 260;
	image_yscale = 20;

	draw_reflection = function(arg0, arg1, arg2) {
		if (!reflection_enabled)
			exit;

		var xxx = x;
		var yyy = y;
		x -= arg0;
		y -= arg1;
		y += (fake_height * 4);
		var _hei = 100;
		shader_set_uniform_f(arg2, yyy - arg1);
		image_yscale = -image_yscale;
		var yoff = 0;

		with (pedestal) {
			if (holding_huge_watering_can) {
				if ((obj_mainchara.image_index % 2) == 1)
					yoff = 2;

				var targx = other.x + 130;
				var targy = other.y;
				var sprkr = 7279;
				var sprsu = 809;
				var sprra = 2805;
				var heioff = 80;

				if (is_pouring) {
					if (can_xscale == 1) {
						sprkr = 3082;
						sprsu = 8340;
						sprra = 8274;
					} else {
						sprkr = 7279;
						sprsu = 5202;
						sprra = 864;
					}

					yoff = 14;
					draw_sprite_ext(sprkr, 0, targx - 18, (targy + heioff) - 4, 2, -2, 0, c_white, 1);
					draw_sprite_ext(sprsu, 1.5 + (0.5 * can_xscale), targx - 18 - 40, targy + 10 + heioff, 2, -2, 0, c_white, 1);
					draw_sprite_ext(sprra, 1.5 - (0.5 * can_xscale), (targx - 18) + 40, targy + 12 + heioff, 2, -2, 0, c_white, 1);
				} else {
					is_pouring = false;

					if (global.facing == 0) {
						sprkr = 1252;
						sprsu = 7325;
						sprra = 6855;
					} else if (global.facing == 1) {
						sprkr = 3082;
						sprsu = 7946;
						sprra = 1813;
					} else if (global.facing == 2) {
						sprkr = 1070;
						sprsu = 7658;
						sprra = 1336;
					}

					draw_sprite_ext(sprkr, obj_mainchara.image_index, targx - 18, (targy + heioff) - 4, 2, -2, 0, c_white, 1);
					draw_sprite_ext(sprsu, obj_mainchara.image_index, targx - 18 - 40, targy + heioff + 10, 2, -2, 0, c_white, 1);
					draw_sprite_ext(sprra, obj_mainchara.image_index, (targx - 18) + 40, targy + heioff + 12, 2, -2, 0, c_white, 1);
				}

				if (!watering_can_gone)
					draw_sprite_ext(spr_wateringcan_huge, is_pouring == 1, targx, (targy + heioff) - 12, 2 * can_xscale, -2, 0, c_white, 1);
			}
		}

		image_yscale = -image_yscale;
		x = xxx;
		y = yyy;
	};
}

reticle_visible = false;

explode = function() {
	watering_can_gone = true;

	if (holding_huge_watering_can) {
		obj_mainchara.visible = true;

		with (obj_caterpillarchara)
			visible = true;

		holding_huge_watering_can = false;

		with (obj_caterpillarchara) {
			if (name == "susie") {
				x = obj_mainchara.x - 46;
				y = obj_mainchara.y - 16;
			} else {
				x = obj_mainchara.x + 38;
				y = obj_mainchara.y - 12;
			}
		}

		scr_caterpillar_interpolate("all");
		global.facing = 0;

		with (instance_create(watering_can_x, watering_can_y - 40, obj_animation)) {
			sprite_index = spr_realisticexplosion;
			snd_play(snd_badexplosion);
			depth = other.depth;
			scr_darksize();
		}
	}
};
