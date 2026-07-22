if (!surface_exists(clip_surface))
	clip_surface = surface_create(640, 480);

var clip_x = 0;
var clip_y = y;
surface_set_target(clip_surface);
draw_clear_alpha(c_black, 0);
var _sx = 0;
var _sy = 0;
var _camerax = camerax();
var _cameray = cameray();
var static_textures = false;

if (!far_background) {
	with (obj_fusuma_render_helper) {
		static_textures = true;
		var merge_value = 0;
		var blend = c_white;

		with (obj_battlealphaer) {
			merge_value = battlealpha;
			blend = merge_color(c_white, c_black, battlealpha);
		}

		draw_surface_ext(static_fusuma_surface, -_camerax, -_cameray + y, 1, 1, 0, blend, 1);
	}
}

with (obj_plat_fusumawall) {
	if (static_textures && !has_hook)
		continue;

	if (far_background != other.far_background)
		continue;

	if (destroyed)
		continue;

	if (!is_visible)
		continue;

	if (!surface_exists(pattern_surface)) {
		pattern_surface = surface_create(sprite_width, sprite_height);
		create_pattern();
	}

	draw_surface_part_ext(pattern_surface, 0, 0, sprite_width, lerp(0, sprite_height, (hook_y_offset + 8) / sprite_height_noparallax), x - _camerax, y - _cameray, 1, 1, image_blend, image_alpha);
}

if (!far_background) {
	with (obj_fusuma_door) {
		if (destroyed)
			continue;

		if (is_culled)
			continue;

		if (fusuma_ignore)
			continue;

		_sx = x - _camerax;
		_sy = y - _cameray;

		if (_sx > 700 || (_sx + sprite_width) < -60)
			continue;

		gpu_set_colorwriteenable(true, true, true, false);
		draw_sprite_ext(__framesprite, image_index, _sx, _sy, image_xscale, image_yscale, image_angle, c_white, image_alpha);
		draw_sprite_ext(__left_door_sprite, image_index, (_sx + (left_door_offset * image_xscale)) - (door_x * sprite_width), _sy + (fusuma_offset * image_yscale * door_scale), image_xscale, image_yscale * door_scale, image_angle, c_white, image_alpha);
		draw_sprite_ext(__right_door_sprite, image_index, _sx + (right_door_offset * image_xscale) + (door_x * sprite_width), _sy + (fusuma_offset * image_yscale * door_scale), image_xscale, image_yscale * door_scale, image_angle, c_white, image_alpha);
		gpu_set_colorwriteenable(false, false, false, true);
		gpu_set_blendmode_ext_sepalpha(bm_zero, bm_one, bm_one, bm_zero);

		if (!destroyed) {
			draw_sprite_ext(__left_mask_sprite, 0, (_sx + (left_door_offset * image_xscale)) - (door_x * sprite_width), _sy + (fusuma_offset * image_yscale * door_scale), image_xscale, image_yscale * door_scale, 0, c_white, 1);
			draw_sprite_ext(__right_mask_sprite, 0, _sx + (right_door_offset * image_xscale) + (door_x * sprite_width), _sy + (fusuma_offset * image_yscale * door_scale), image_xscale, image_yscale * door_scale, 0, c_white, 1);

			if (!can_open) {
				gpu_set_blendmode_ext_sepalpha(bm_zero, bm_zero, bm_zero, bm_inv_src_alpha);
				draw_sprite_ext(spr_fusuma_door_lock, 0, _sx + (0.5 * sprite_width), _sy + (0.5 * sprite_height), image_xscale, image_yscale, 0, c_white, 1);
			}
		}

		gpu_set_blendmode(bm_normal);
	}
}

draw_set_color(c_white);

if (far_background)
	gpu_set_fog(1, #221100, 0, 0);
else
	gpu_set_fog(1, #662200, 0, 0);

gpu_set_colorwriteenable(true, true, true, false);
gpu_set_alphatestenable(true);

with (obj_mainchara) {
	if (visible)
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_caterpillarchara) {
	if (visible)
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_plat_enm_greenfood_egg) {
	if (visible)
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_orange_puppet) {
	if (visible && image_alpha > 0 && (puppet_alpha > 0 || omega_alpha > 0)) {
		if (!background_only || other.far_background) {
			drawx = x - _camerax;
			drawy = y - _cameray;
			draw_puppet(true);
		}
	}
}

with (obj_terracotta_overworld) {
	if (!visible || depth > other.depth)
		continue;

	if (__silhouette != 5451)
		draw_sprite_ext(__silhouette, image_index, x - _camerax, y - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
	else
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
}

if (!far_background) {
	with (obj_plat_bullet) {
		if (!visible || is_culled)
			continue;

		if (object_index == obj_plat_bulletred_shuriken) {
			if (!is_culled) {
				var x1 = x - _camerax;
				var y1 = y - _cameray;
				var _rs = sign(rotation_speed);

				if (_startsides > 0)
					draw_sprite_ext(spr_circle_24x24, 0, x1, y1, 2, 2, 0, c_white, 1);

				var i = sprite_width - 60;

				while (i > 0) {
					var xxx = x1 + lengthdir_x(i, image_angle);
					var yyy = y1 + lengthdir_y(i, image_angle);

					if (i < 66)
						draw_sprite_part_ext_rot(1406, 0, clamp(20 - i, 0, 40), 0, 80, 40, xxx, yyy, 2, 2, image_angle, image_blend, image_alpha);
					else
						draw_sprite_ext(spr_faqua_knife_turning, 0, xxx, yyy, 2, -2 * _rs, image_angle + (5 * _rs), image_blend, image_alpha);

					i -= 66;
				}
			}
		} else {
			draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
		}
	}
}

with (obj_plat_entity) {
	if (!visible)
		continue;

	if (image_alpha <= 0)
		continue;

	if (depth < other.depth)
		continue;

	if (object_index == obj_plat_npc) {
		if (!other.far_background)
			draw_sprite_ext(sprite_draw, sprite_image_index % sprite_get_number(sprite_draw), (x - _camerax - (sprite_offset_x * image_xscale)) + shakex, (y - _cameray - (sprite_offset_y * image_yscale)) + shakey, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

		continue;
	} else if (object_index == obj_plat_enm_orange_miniboss || object_index == obj_plat_enm_smallglove) {
		var xs = image_xscale;
		var ys = image_yscale;
		image_xscale *= xscale_mod;
		image_yscale *= yscale_mod;
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
		image_xscale = xs;
		image_yscale = ys;
	} else if (object_index == obj_plat_follower) {
		if (!other.far_background) {
			with (back_marker) {
				draw_sprite_ext(spr_plat_ralsei_hanging_back_loop, 0, x - _camerax, y - _cameray - 20, image_xscale, image_yscale * 20, 0, image_blend, image_alpha);
				draw_sprite_ext(spr_plat_ralsei_hanging_back, image_index, x - _camerax, y - _cameray, image_xscale, 2, 0, image_blend, image_alpha);
			}

			if (is_platform_mode == 3 && !long) {
				var frame = 0;
				var yy = (y - _cameray - (11 * image_yscale)) + (4 * image_index);

				with (obj_plat_player) {
					if (x < (other.x - (11 * image_xscale)))
						frame = 1;
				}

				if (image_index > 0)
					frame = 2;

				draw_sprite_ext(spr_plat_ralsei_hanging_head, frame, x - _camerax - (11 * image_xscale), yy, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
			}
		}
	}

	draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_semisolid_platform) {
	if (!visible)
		continue;

	var xx = x;
	var yy = y;
	x -= _camerax;
	y -= _cameray;
	var ia = image_alpha;
	var ic = image_blend;
	image_alpha = 1;
	image_blend = c_black;
	draw_self();
	x = xx;
	y = yy;
	imaage_alpha = ia;
	image_blend = ic;
}

with (obj_treasure_room) {
	if (!visible)
		continue;

	draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_plat_asset) {
	if (!visible)
		continue;

	draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, image_alpha);
}

with (obj_plat_vfx) {
	if (!visible)
		continue;

	draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_custom_particle_system) {
	if (!visible)
		continue;

	if (skip_fusuma)
		continue;

	var num_particles = array_length(particle_data);

	for (var i = 0; i < num_particles; i++) {
		with (particle_data[i])
			draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
	}
}

with (obj_dw_garden_secretfox) {
	if (!visible)
		continue;

	if (__silhouette != 5451) {
		__sil_image_index += __sil_image_speed;
		draw_sprite_ext(__silhouette, __sil_image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
	} else {
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
	}
}

with (obj_overworld_foxbullet) {
	if (!visible)
		continue;

	if (__silhouette != 5451) {
		__sil_image_index += __sil_image_speed;
		draw_sprite_ext(__silhouette, __sil_image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
	} else if (!reveal_fox) {
		draw_sprite_ext(spr_dw_garden_fox_run, current_time / 500, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
	} else {
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
	}
}

with (obj_overworldbulletparent) {
	if (!visible)
		continue;

	if (__silhouette != 5451) {
		__sil_image_index += __sil_image_speed;
		draw_sprite_ext(__silhouette, __sil_image_index, ((x - _camerax) + (0.5 * sprite_width)) - (0.5 * (sprite_get_width(__silhouette) - (2 * sprite_get_xoffset(__silhouette))) * image_xscale), bbox_bottom - ((sprite_get_height(__silhouette) - sprite_get_yoffset(__silhouette)) * image_yscale) - clip_y, 2, 2, image_angle, c_black, 1);
	} else {
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
	}
}

with (obj_terracotta_stationary_overworld) {
	if (!visible)
		continue;

	if (__silhouette != 5451)
		draw_sprite_ext(__silhouette, image_index, ((x - _camerax) + (0.5 * sprite_width)) - (0.5 * (sprite_get_width(__silhouette) - (2 * sprite_get_xoffset(__silhouette))) * image_xscale), bbox_bottom - ((sprite_get_height(__silhouette) - sprite_get_yoffset(__silhouette)) * image_yscale) - clip_y, image_xscale, image_yscale, image_angle, c_black, 1);
	else
		draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
}

if (!far_background) {
	with (obj_shadowplatformController) {
		for (var i = 0; i < array_length(static_shapes); i++) {
			var sh = static_shapes[i];

			if ((sh.x + (sh.image_xscale * 40)) < _camerax)
				continue;

			if (sh.x > (_camerax + 640))
				continue;

			if ((sh.y + (sh.image_yscale * 40)) < _cameray)
				continue;

			if (sh.y > (_cameray + 480))
				continue;

			var xscale = sh.image_xscale * 40;
			var yscale = sh.image_yscale * 40;

			if (yscale < 40) {
				draw_sprite_ext(spr_pxwhite, 0, sh.x - _camerax, sh.y - _cameray, xscale, yscale * 0.5, 0, c_black, plat_alpha);
				draw_sprite_ext(spr_pxwhite, 0, (sh.x - _camerax) + 6, (sh.y + (0.5 * yscale)) - _cameray, xscale - 12, yscale * 0.5, 0, c_black, plat_alpha);
			} else {
				draw_sprite_ext(spr_pxwhite, 0, sh.x - _camerax, sh.y - _cameray, xscale, yscale, 0, c_black, plat_alpha);
			}
		}

		for (var i = 0; i < number_of_platforms; i++) {
			var sh = shape[i];
			var locy = loc.y + (sh.y * 40);
			var xscale = 1;
			var yscale = 1;
			var alpha = plat_alpha;
			var col = 0;

			if (using == i) {
				alpha = alpha * (0.75 + (0.25 * sin(alpha_siner * 0.15)));
				col = 16777215;
			}

			draw_sprite_ext(sh.sprite_index, 0, (loc.x + (sh.x * 40)) - _camerax, locy - _cameray, xscale, yscale, 0, col, alpha);
		}
	}
}

with (obj_scissor_flower_chaser_scissor) {
	if (!visible)
		continue;

	draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_marker_fusuma) {
	if (!visible)
		continue;

	if (other.far_background)
		continue;

	if (sprite_index == -1)
		continue;

	draw_sprite_ext(sprite_index, image_index, x - _camerax, y - _cameray, image_xscale, image_yscale, image_angle, c_black, 1);
}

with (obj_marker_fusuma_fancy) {
	if (!visible)
		continue;

	if (sprite_index == -1)
		continue;

	if (!variable_instance_exists(id, "fusuma"))
		continue;

	var xx = x;
	var yy = y;
	var ib = image_blend;
	x -= _camerax;
	y -= _cameray;
	image_blend = c_black;
	draw_func();
	x = xx;
	y = yy;
	image_blend = ib;
}

with (obj_waterable_flower_small) {
	if (!visible)
		continue;

	var sx = x - _camerax;
	var sy = y - _cameray;
	var col = merge_color(c_white, c_aqua, auto_regrow > 0);
	draw_sprite_ext(sprite_index, image_index % 3, sx, sy, image_xscale, image_yscale, image_angle, col, image_alpha);
	draw_sprite_ext(sprite_index, (image_index % 3) + 3, sx, sy, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
	draw_sprite_ext(sprite_index, (image_index % 3) + 6, sx, sy, image_xscale, image_yscale, image_angle, center_blend, image_alpha);
}

gpu_set_fog(1, c_white, 0, 0);
gpu_set_colorwriteenable(true, true, true, true);
gpu_set_alphatestenable(false);
draw_set_blend_mode(bm_normal);
gpu_set_fog(0, c_white, 0, 0);
surface_reset_target();
draw_surface_ext(clip_surface, _camerax, _cameray, 1, 1, 0, c_white, 0.5);
draw_set_color(c_red);

with (obj_plat_fusumawall) {
	if (!is_visible)
		continue;

	if (far_background != other.far_background)
		continue;

	var xx = x;
	var yy = y;
	var _xscale = abs(image_xscale) * true_picscale;
	var _yscale = abs(image_yscale) * true_picscale;

	if (has_hook)
		draw_sprite_ext(spr_pxwhite, 0, xx, yy + hook_y_offset, sprite_width, 8, 0, framecolor, 1);

	draw_sprite_stretched_ext(spr_plat_fusuma_frame_thin, fusuma_frame, xx, yy, (20 / abs(true_picscale)) * _xscale, (20 / abs(true_picscale)) * _yscale, image_blend, 1);
}

draw_set_color(c_white);
