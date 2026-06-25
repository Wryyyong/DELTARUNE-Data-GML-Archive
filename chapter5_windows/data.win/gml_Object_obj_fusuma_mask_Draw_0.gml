if (scr_battlebg_fullalpha())
	exit;

if (instance_exists(obj_plat_fusuma_mask))
	exit;

if (!surface_exists(clip_surface))
	clip_surface = surface_create(640, mask_height);

if (count > 0)
	y = fusuma[0].y;

var _cameray = cameray();

if (_cameray > (y + mask_height) || (_cameray + 480) < y)
	exit;

var _camerax = camerax();
draw_set_color(c_white);
surface_set_target(clip_surface);
draw_clear_alpha(c_black, 0);
var _sx = 0;
var _sy = 0;
var clip_x = 0;
var clip_y = y;

for (var i = 0; i < count; i++) {
	with (fusuma[i]) {
		if (object_index == obj_plat_fusumawall) {
			if (destroyed)
				continue;

			if (!is_visible)
				continue;

			if (depth != (other.depth + 1))
				continue;

			var fb = false;

			with (obj_plat_fusuma_mask) {
				if (far_background == other.far_background) {
					fb = true;
					break;
				}
			}

			if (fb)
				continue;

			if (_sx > 640 || (_sx + sprite_width) < 0)
				continue;

			var xx = x - _camerax;
			var yy = y - clip_y;
			var dist_to_cover_x = (20 * image_xscale) / picscale;
			var dist_to_cover_y = (20 * image_yscale) / picscale;
			var wid = sprite_get_width(painting);
			var hei = sprite_get_height(painting);
			var uvx = uv_x;
			var uvy = uv_y;

			while (dist_to_cover_x > 0) {
				while (dist_to_cover_y > 0) {
					draw_sprite_part_ext(painting, image_index, uvx, uvy, dist_to_cover_x, dist_to_cover_y, xx, yy, picscale, picscale, image_blend, image_alpha);
					yy += ((hei - uvy) * picscale);
					dist_to_cover_y -= (hei - uvy);
					uvy = 0;
				}

				xx += ((wid - uvx) * picscale);
				dist_to_cover_x -= (wid - uvx);
				uvx = 0;
				yy = y - clip_y;
				uvy = uv_y;
				dist_to_cover_y = (20 * image_yscale) / picscale;
			}

			gpu_set_blendmode(bm_normal);
		} else if (destroyed) {
		} else if (is_culled) {
		} else {
			_sx = x - _camerax;
			_sy = y - _cameray;

			if (_sx > 700 || (_sx + sprite_width) < -60) {
			} else {
				gpu_set_colorwriteenable(true, true, true, false);
				draw_sprite_ext(__framesprite, image_index, _sx, 0, image_xscale, image_yscale, image_angle, c_white, image_alpha);
				draw_sprite_ext(__left_door_sprite, image_index, (_sx + (left_door_offset * image_xscale)) - (door_x * sprite_width), fusuma_offset * image_yscale * door_scale, image_xscale, image_yscale * door_scale, image_angle, c_white, image_alpha);
				draw_sprite_ext(__right_door_sprite, image_index, _sx + (right_door_offset * image_xscale) + (door_x * sprite_width), fusuma_offset * image_yscale * door_scale, image_xscale, image_yscale * door_scale, image_angle, c_white, image_alpha);
				gpu_set_colorwriteenable(false, false, false, true);
				gpu_set_blendmode_ext_sepalpha(bm_zero, bm_one, bm_one, bm_zero);

				if (!destroyed) {
					draw_sprite_ext(__left_mask_sprite, 0, (_sx + (left_door_offset * image_xscale)) - (door_x * sprite_width), fusuma_offset * image_yscale * door_scale, image_xscale, image_yscale * door_scale, 0, c_white, 1);
					draw_sprite_ext(__right_mask_sprite, 0, _sx + (right_door_offset * image_xscale) + (door_x * sprite_width), fusuma_offset * image_yscale * door_scale, image_xscale, image_yscale * door_scale, 0, c_white, 1);

					if (!can_open) {
						gpu_set_blendmode_ext_sepalpha(bm_zero, bm_zero, bm_zero, bm_inv_src_alpha);
						draw_sprite_ext(spr_fusuma_door_lock, 0, _sx + (0.5 * sprite_width), 0.5 * sprite_height, image_xscale, image_yscale, 0, c_white, 1);
					}
				}

				gpu_set_blendmode(bm_normal);
			}
		}
	}
}

gpu_set_fog(1, #662200, 0, 0);
gpu_set_colorwriteenable(true, true, true, false);
gpu_set_alphatestenable(true);

with (obj_mainchara) {
	if (visible)
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
}

for (var i = 0; i < array_length(additional_objects); i++) {
	with (additional_objects[i]) {
		if (visible)
			draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
	}
}

with (obj_caterpillarchara) {
	if (visible)
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_terracotta_overworld) {
	if (!visible || depth > other.depth)
		continue;

	if (__silhouette != 5450)
		draw_sprite_ext(__silhouette, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
	else
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_orange_puppet) {
	if (visible) {
		drawx = x - _camerax;
		drawy = y - clip_y;
		draw_puppet(true);
	}
}

with (obj_plat_bullet) {
	if (!visible)
		continue;

	if (is_culled)
		continue;

	if (object_index == obj_plat_bulletred_shuriken) {
		var xx = (x - _camerax) + lengthdir_x(32, image_angle);
		var yy = (y - clip_y) + lengthdir_y(32, image_angle);
		draw_sprite_ext(sprite_index, image_index, xx, yy, image_xscale, image_yscale, image_angle, c_black, 1);
	} else {
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
	}
}

with (obj_plat_entity) {
	if (!visible)
		continue;

	if (is_culled)
		continue;

	if (depth < other.depth)
		continue;

	if (object_index == obj_plat_npc)
		draw_sprite_ext(sprite_draw, sprite_image_index % sprite_get_number(sprite_draw), (x - _camerax - (sprite_offset_x * image_xscale)) + shakex, (y - clip_y - (sprite_offset_y * image_yscale)) + shakey, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
	else
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_treasure_room) {
	if (!visible)
		continue;

	draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_plat_vfx) {
	if (!visible)
		continue;

	draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_dw_garden_secretfox) {
	if (!visible)
		continue;

	if (__silhouette != 5450) {
		__sil_image_index += __sil_image_speed;
		draw_sprite_ext(__silhouette, __sil_image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
	} else {
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
	}
}

if (instance_exists(obj_dw_fcastle_foxhunt)) {
	with (obj_jump_to_point) {
		with (body_obj) {
			if (variable_instance_exists(other.target, "__silhouette") && other.target.__silhouette != 5450) {
				other.target.__sil_image_index += other.target.__sil_image_speed;
				draw_sprite_ext(other.target.__silhouette, other.target.__sil_image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
			} else {
				draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
			}
		}
	}
}

with (obj_overworld_foxbullet) {
	if (!visible)
		continue;

	if (is_culled)
		continue;

	if (depth < other.depth)
		continue;

	if (__silhouette != 5450) {
		__sil_image_index += __sil_image_speed;
		draw_sprite_ext(__silhouette, __sil_image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
	} else {
		if (!reveal_fox)
			draw_sprite_ext(spr_dw_garden_fox_run, current_time / 500, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);

		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
	}
}

with (obj_marker_fusuma) {
	if (!visible)
		continue;

	if (__silhouette != 5450) {
		__sil_image_index += __sil_image_speed;
		draw_sprite_ext(__silhouette, __sil_image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
	} else if (sprite_index == -1) {
	} else {
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
	}
}

with (obj_overworldbulletparent) {
	if (!visible)
		continue;

	if (__silhouette != 5450) {
		__sil_image_index += __sil_image_speed;
		draw_sprite_ext(__silhouette, __sil_image_index, ((x - _camerax) + (0.5 * sprite_width)) - (0.5 * (sprite_get_width(__silhouette) - (2 * sprite_get_xoffset(__silhouette))) * image_xscale), bbox_bottom - ((sprite_get_height(__silhouette) - sprite_get_yoffset(__silhouette)) * image_yscale) - clip_y, 2, 2, image_angle, c_black, 1);
	} else {
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
	}
}

with (obj_terracotta_stationary_overworld) {
	if (is_culled)
		continue;

	if (!visible)
		continue;

	if (__silhouette != 5450)
		draw_sprite_ext(__silhouette, image_index, ((x - _camerax) + (0.5 * sprite_width)) - (0.5 * (sprite_get_width(__silhouette) - (2 * sprite_get_xoffset(__silhouette))) * image_xscale), bbox_bottom - ((sprite_get_height(__silhouette) - sprite_get_yoffset(__silhouette)) * image_yscale) - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
	else
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_plat_enm_greenfood_egg) {
	if (!visible)
		continue;

	draw_sprite_ext(sprite_index, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
}

gpu_set_fog(1, c_white, 0, 0);
gpu_set_colorwriteenable(true, true, true, true);
gpu_set_alphatestenable(false);
draw_set_blend_mode(bm_normal);
gpu_set_fog(0, c_white, 0, 0);
surface_reset_target();
gpu_set_blendmode(bm_normal);
draw_surface_ext(clip_surface, _camerax, y, 1, 1, 0, c_white, 0.5);
draw_set_color(c_red);

with (obj_plat_fusumawall) {
	var fb = false;

	with (obj_plat_fusuma_mask) {
		if (far_background == other.far_background) {
			fb = true;
			break;
		}
	}

	if (fb)
		continue;

	if (depth != (other.depth + 1))
		continue;

	var xx = x;
	var yy = y;
	var _xscale = abs(image_xscale) * picscale;
	var _yscale = abs(image_yscale) * picscale;
	draw_sprite_stretched_ext(spr_plat_fusuma_frame_thin, fusuma_frame, xx, yy, (20 / abs(picscale)) * _xscale, (20 / abs(picscale)) * _yscale, image_blend, 1);
}

draw_set_color(c_white);
