var camy = cameray();
var render_ypos = round(camy / tile_height_fine);
var render_ypos_start = render_ypos - 1;
var render_ypos_end = render_ypos + 25;

if (render_ypos_start < 0)
	render_ypos_start = 0;

if (render_ypos_end > verticaltilecount)
	render_ypos_end = verticaltilecount;

tower_x += tower_xshake;
tower_y += tower_yshake;
var cx = camerax();
var cy = camy;
cx = 0;
cy = 0;
var cull_top = render_ypos_start * other.tile_height_fine;
var cull_bottom = render_ypos_end * other.tile_height_fine;
var xscale_scaled = 1 / tile_width_fine;
var kr_x = tower_x + 20;

if (instance_exists(obj_climb_kris))
	kr_x = obj_climb_kris.x;

with (obj_rotating_tower_prebake_zone) {
	if ((y + sprite_height) < cull_top || y > cull_bottom)
		continue;

	for (var i = x; i < (x + (10 * image_xscale)); i += 40) {
		var imgidx = floor((i - x) / 40);
		var _tilex = (i / 40) % other.horizontaltilecount;

		if (_tilex > (other.horizontaltilecount - 1))
			_tilex -= (other.horizontaltilecount - 1);
		else if (_tilex < 0)
			_tilex += (other.horizontaltilecount - 1);

		if (other.tile_vis[_tilex] == 1)
			draw_sprite_ext(prebake_sprite, imgidx, other.tower_x + other.tile_x[_tilex] + other.tile_xscale[_tilex], y, (other.tile_xscale[_tilex] * -2) / other.tile_width_fine, 2, 0, other.tile_color[_tilex], 1);
	}
}

with (obj_climb_obstacle) {
	if ((y + sprite_height) < cull_top || y > cull_bottom)
		continue;

	if (object_index == obj_climb_water) {
		var _tilex = (scr_even(x + drawx) * xscale_scaled) + 1;

		if (_tilex > (other.horizontaltilecount - 1))
			_tilex -= (other.horizontaltilecount - 1);
		else if (_tilex < 0)
			_tilex += (other.horizontaltilecount - 1);

		if (other.tile_vis[_tilex] == 1)
			draw_sprite_ext(spr_pxteal_40, image_index, other.tower_x + other.tile_x[_tilex], scr_even(y + drawy), other.tile_xscale[_tilex] / other.tile_width_fine, height / 40, 0, other.tile_color[_tilex], 0.8);
	} else if (object_index == obj_climb_boostenemy) {
		if (is_culled)
			continue;

		var img_idx = 12 - ((((other.tower_angle + other.tower_angle_add + 20) * 2.44) % 60) * 0.2);

		if (damagecon >= 2)
			d3d_set_fog(true, c_aqua, 0, 1);

		draw_sprite_ext(sprite_index, img_idx, other.tower_x, y - 20, 2, 2, 0, image_blend, 1);
		var crummy_angle = floor(other.tower_angle / 2) * 2;
		var leaf_angle_difference = angle_difference(leaf_angle, crummy_angle);

		if (abs(leaf_angle_difference) < 90) {
			img_idx = 4.5 + ((leaf_angle_difference / 360) * 9);
			draw_sprite_ext(spr_climb_booster_leaf, img_idx, other.tower_x + (sin(degtorad(leaf_angle_difference)) * 160), y - 10, 2, 2, 0, image_blend, image_alpha);
		}

		if (damagecon >= 2)
			d3d_set_fog(false, c_white, 0, 1);
	} else if (object_index == obj_climb_enemy) {
		var _tilex = (x * xscale_scaled) + 1;

		if (_tilex > (other.horizontaltilecount - 1))
			_tilex -= (other.horizontaltilecount - 1);
		else if (_tilex < 0)
			_tilex += (other.horizontaltilecount - 1);

		if (other.tile_vis[_tilex] == 1)
			draw_sprite_ext(sprite_index, image_index, other.tower_x + shakex + other.tile_x[_tilex], y - 20, other.tile_xscale[_tilex] / other.tile_width_fine, 1, 0, other.tile_color[_tilex], 1);
	} else if (object_index == obj_climb_waterbucket) {
		var _tilex = (x * xscale_scaled) + 1;

		if (_tilex > (other.horizontaltilecount - 1))
			_tilex -= (other.horizontaltilecount - 1);
		else if (_tilex < 0)
			_tilex += (other.horizontaltilecount - 1);

		if (other.tile_vis[_tilex] == 1) {
			draw_sprite_ext(sprite_index, image_index, other.tower_x + other.tile_x[_tilex], y, (other.tile_xscale[_tilex] * 2) / other.tile_width_fine, 2.2, 0, other.tile_color[_tilex], 1);

			if (drawwater > 0) {
				var spr = 1269;
				draw_sprite_ext(spr, sprite_get_number(spr) - (drawwater / 3), other.tower_x + other.tile_x[_tilex], y, (other.tile_xscale[_tilex] * 2) / other.tile_width_fine, 2.2, 0, other.tile_color[_tilex], 1);
			}
		}
	} else if (object_index == obj_climb_watergenerator) {
		var _tilex = (x * xscale_scaled) + 1;

		if (_tilex > (other.horizontaltilecount - 1))
			_tilex -= (other.horizontaltilecount - 1);
		else if (_tilex < 0)
			_tilex += (other.horizontaltilecount - 1);

		if (other.tile_vis[_tilex] == 1) {
			draw_sprite_ext(spr_climb_waterbucket, image_index, other.tower_x + other.tile_x[_tilex], y, (other.tile_xscale[_tilex] * 2) / other.tile_width_fine, -2, 0, other.tile_color[_tilex], 1);

			if (drawwater > 0) {
				var spr = 1269;
				draw_sprite_ext(spr, sprite_get_number(spr) - (drawwater / 3), other.tower_x + other.tile_x[_tilex], y, (other.tile_xscale[_tilex] * 2) / other.tile_width_fine, 2.2, 0, other.tile_color[_tilex], 1);
			}
		}
	} else if (object_index != obj_climbstarter && object_index != obj_climb_susie) {
		var adjustment = 1;

		if (other.appearance == 1)
			adjustment = 3;

		var _tilex = (x * xscale_scaled) + adjustment;

		if (_tilex > (other.horizontaltilecount - 1))
			_tilex -= (other.horizontaltilecount - 1);
		else if (_tilex < 0)
			_tilex += (other.horizontaltilecount - 1);

		if (other.tile_vis[_tilex] == 1)
			draw_sprite_ext(sprite_index, image_index, other.tower_x + other.tile_x[_tilex], y, other.tile_xscale[_tilex] / other.tile_width_fine, 1, 0, other.tile_color[_tilex], 1);
	}
}

with (obj_oflash_tower) {
	var _tilex = x * xscale_scaled;

	if (_tilex > (other.horizontaltilecount - 1))
		_tilex -= (other.horizontaltilecount - 1);
	else if (_tilex < 0)
		_tilex += (other.horizontaltilecount - 1);

	var _xoff = x % other.tile_width_fine;
	siner += flashspeed;

	if (other.tile_vis[_tilex] == 1) {
		d3d_set_fog(true, image_blend, 0, 1);
		draw_sprite_ext(sprite_index, image_index, other.tower_x + other.tile_x[_tilex] + _xoff, y, other.tile_xscale[_tilex] / other.tile_width_fine, 1, 0, other.tile_color[_tilex], sin(siner / 3));
		d3d_set_fog(false, c_black, 0, 0);
	}
}

with (obj_afterimage_cut_half_tower) {
	var _tilex = (x * xscale_scaled) + 1;

	if (_tilex > (other.horizontaltilecount - 1))
		_tilex -= (other.horizontaltilecount - 1);
	else if (_tilex < 0)
		_tilex += (other.horizontaltilecount - 1);

	siner++;

	if (other.tile_vis[_tilex] == 1) {
		var _x = (other.tower_x + other.tile_x[_tilex]) - 20;

		if (flash) {
			d3d_set_fog(true, c_white, 0, 1);
			d3d_set_fog(false, c_black, 0, 0);
			flash = false;
			exit;
		}

		var _xscale = 1;
		var _yscale = 1;
		var hw = width / 2;
		var hh = height / 2;
		var m = lerp_ease_out(0, sprite_height / 2, (siner + 2) / 10, 1);
		image_alpha -= faderate;
		draw_sprite_part_ext(sprite_index, image_index, 0, 0, hw * 2, hh, _x - (width / 2), y - m - ((yo * _yscale) / 2), _xscale, image_yscale, image_blend, image_alpha);
		draw_sprite_part_ext(sprite_index, image_index, 0, hh, hw * 2, hh, _x - (width / 2), (y + m) - ((yo * _yscale) / 2), _xscale, image_yscale, image_blend, image_alpha);
	}

	if (image_alpha < 0)
		instance_destroy();
}

with (obj_rotating_bullet_new)
	enabled = (y + sprite_height) >= cull_top && y <= cull_bottom;

if (appearance == 0) {
	draw_sprite_ext(spr_whitegradientdown_40, 0, (tower_x - tower_radius) + tile_width, tower_y + 400, -verticaltilecount, 1, 270, c_black, 0.6 * col_blend);
	draw_sprite_ext(spr_whitegradientdown_40, 0, (tower_x + tower_radius) - tile_width, tower_y + 400, verticaltilecount, 1, 90, c_black, 0.6 * col_blend);
}

tower_x -= tower_xshake;
tower_y -= tower_yshake;
