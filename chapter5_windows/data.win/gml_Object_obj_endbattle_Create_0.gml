alarm[0] = 15;
con = 0;

with (obj_battleback)
	destroy = 1;

count = 0;
global.flag[49] = global.tension;
global.tension = 0;
var target = 1200;

if (i_ex(obj_climb_kris))
	target = 1166;

if (i_ex(obj_plat_player))
	target = 912;

var becomes_platmode = false;

if (global.specialbattle == 0 || global.specialbattle == 3) {
	c[0] = scr_dark_marker(global.heromakex[0], global.heromakey[0], spr_krisr_dark);

	if (i_ex(global.cinstance[0])) {
		count += 1;
		c[1] = scr_dark_marker(global.heromakex[1], global.heromakey[1], global.cinstance[0].rsprite);

		if (global.cinstance[0].encounter_return_offset != undefined) {
			c[1].sprite_index = global.cinstance[0].encounter_return_offset[0];
			c[1].x += global.cinstance[0].encounter_return_offset[1];
			c[1].y += global.cinstance[0].encounter_return_offset[2];
			c[1].image_xscale = global.cinstance[0].encounter_return_offset[3];
			becomes_platmode = true;

			with (obj_mainchara)
				cutscene = 1;
		}
	}

	if (i_ex(global.cinstance[1])) {
		count += 1;
		c[2] = scr_dark_marker(global.heromakex[2], global.heromakey[2], global.cinstance[1].rsprite);

		if (global.cinstance[1].encounter_return_offset != undefined) {
			c[2].sprite_index = global.cinstance[1].encounter_return_offset[0];
			c[2].x += global.cinstance[1].encounter_return_offset[1];
			c[2].y += global.cinstance[1].encounter_return_offset[2];
			c[2].image_xscale = global.cinstance[1].encounter_return_offset[3];
		}
	}

	for (i = 0; i < (count + 1); i += 1) {
		if (i == 0) {
			var xoffset = 0;
			var yoffset = 0;

			if (becomes_platmode) {
				xoffset -= 19;
				yoffset -= 38;
			}

			c[i].direction = point_direction(c[i].x, c[i].y, target.x + xoffset, target.y + yoffset);
			c[i].speed = point_distance(c[i].x, c[i].y, target.x + xoffset, target.y + yoffset) / 10;
			c[i].depth = 200 - (i * 20);
		}

		if (i == 1 || i == 2) {
			if (i_ex(obj_climb_kris)) {
				with (c[i])
					scr_lerpvar("image_alpha", 1, 0, 10);

				c[i].direction = point_direction(c[i].x, c[i].y, obj_climb_kris.x, obj_climb_kris.y);
				c[i].speed = point_distance(c[i].x, c[i].y, obj_climb_kris.x, obj_climb_kris.y) / 10;
				c[i].depth = 200 - (i * 20);
			} else {
				var xoffset = 0;
				var yoffset = 0;
				c[i].direction = point_direction(c[i].x, c[i].y, global.cinstance[i - 1].x + xoffset, global.cinstance[i - 1].y + yoffset);
				c[i].speed = point_distance(c[i].x, c[i].y, global.cinstance[i - 1].x + xoffset, global.cinstance[i - 1].y + yoffset) / 10;
				c[i].depth = 200 - (i * 20);
			}
		}
	}

	alarm[0] = 10;
}

if (global.flag[9] == 1)
	snd_volume(global.batmusic[1], 0, alarm[0]);
