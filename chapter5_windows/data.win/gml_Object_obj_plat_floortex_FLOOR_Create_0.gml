event_inherited();
performs_culling_checks = true;
layer_floor[0] = -4;
layer_wall[0] = -4;
gen = false;
surfaces_need_refresh = false;
init2 = false;
layids = [];
wall_layids = [];
sloped = 0;
slopeLY = 0;
slopeRY = 0;
slopeLYplat = 0;
slopeRYplat = 0;
darken_blend = 0;
cliffglow_mode = 0;
cliffcolor_mode = 0;
suncolor_mode = 0;
back_width = sprite_width;
back_height = 0;
back_x = x;
back_starty = 0;
back_col = 16777215;
front_width = sprite_width;
front_height = 0;
front_x = x;
front_col = 16777215;
front_starty = 0;
_left = 0;
_right = 0;
debugmode = 0;
surf = -4;
front_surf = -4;
back_surf = -4;
skip_main_export = true;
skip_back_export = true;
skip_front_export = true;
has_front = array_length(front_sprite);
has_main = array_length(sprite);
has_back = array_length(back_sprite);
surface_method = (instance_exists(obj_grassanim_new) || instance_exists(obj_plat_tileset_anim)) && can_render_grass;
draw_all_surfaces = instance_exists(obj_plat_tileset_anim) && can_render_grass;

generate_bounds = function() {
	_left = min(back_x, front_x, bbox_left) - bbox_left;
	_right = max(back_width, front_width, bbox_right) - bbox_right;
};

is_onscreen = function() {
	if (instance_exists(obj_plat_camera)) {
		__obj = argument0;

		if ((bbox_right + _right) < (obj_plat_camera.x - 320) || (bbox_left + _left) > (obj_plat_camera.x + 320) || (bbox_bottom + front_height) < (obj_plat_camera.y - 240) || (bbox_top - back_height) > (obj_plat_camera.y + 240))
			return false;
		else
			return true;
	}

	var vcamx = camera_get_view_x(view_camera[0]);
	var vcamy = camera_get_view_y(view_camera[0]);

	if ((bbox_right + _right) < vcamx || (bbox_left + _left) > (vcamx + 640) || (bbox_bottom + front_height) < vcamy || (bbox_top - back_height) > (vcamy + 480))
		return false;
	else
		return true;
};

strips = [];
onscreen = true;
fade_amount = 0;
is_generated = false;
u_starty = shader_get_uniform(shd_fadetoblack, "starty");
u_starta = shader_get_uniform(shd_fadetoblack, "starta");
u_endy = shader_get_uniform(shd_fadetoblack, "endy");
u_enda = shader_get_uniform(shd_fadetoblack, "enda");
u_col = shader_get_uniform(shd_fadetoblack, "col");
u_fadeamount = shader_get_uniform(shd_fadetoblack, "fadeamount");
num_layers = 0;
num_wall_layers = 0;

initialize = function() {
	if (!gen) {
		scr_calculate_floortex_background_depth();
		var _slope = instance_place(x, y, obj_plat_slope);
		var _ramp = instance_place(x, y, obj_dash_ramp);

		if (instance_exists(_slope) && !instance_exists(_ramp)) {
			sloped = 1;

			if (_slope.image_xscale > 0)
				slopeRYplat = _slope.y2 - _slope.y1;
			else
				slopeLYplat = _slope.y2 - _slope.y1;

			_slope.visible = 0;
			cull_buffer_top = max(cull_buffer_top, abs(slopeLYplat), abs(slopeRYplat));
		}

		gen = true;

		if (global.floortex_load_mode == 0 || (array_length(sprite) + array_length(front_sprite) + array_length(back_sprite)) == 0) {
			scr_floortex_setFloorLayers(floor_layers);
			scr_floortex_setWallLayers(wall_layers);
			scr_floortex_generate();
			is_generated = true;
		} else {
			scr_floortex_setFloorLayers(floor_layers);
			scr_floortex_setWallLayers(wall_layers);
			scr_floortex_initialize();
		}

		var extradepth = 0;

		if (render_in_front)
			extradepth -= 1000000;

		var depth_top = (1200000 - (bbox_top * 10)) + depthbonus + 200000 + extradepth;
		var depth_bot = (1200000 - (bbox_bottom * 10)) + depthbonus + 200000 + extradepth;
		depth = depth_top;

		if (surface_method) {
			if (can_render_grass) {
				cull_buffer_top += 40;
				var limit = surface_height * 0.5;

				if (draw_all_surfaces)
					limit = 0;

				for (var i = 0; i <= limit; i++) {
					var strip = instance_create(0, 0, obj_plat_vertical_floor_grass_strip);
					array_push(strips, strip);
					strip.index = i;
					strip.owner = self;
					strip.depth = lerp(depth_bot, depth_top, i / max(limit, 1));
					strip.remdepth = strip.depth;
				}
			}
		}
	}
};

draw_front_floortex = function() {
	if (sprite_exists(front_sprite[frame])) {
		var col = merge_color(c_white, front_col, darken_blend);

		if (sloped)
			draw_sprite_pos_fixed_col(front_sprite[frame], 1, front_x, bbox_bottom + 1 + slopeLY, front_x + front_width, bbox_bottom + slopeRY, front_x + front_width, bbox_bottom + front_height + slopeRY, front_x, bbox_bottom + front_height + slopeLY, col, image_alpha);
		else
			draw_sprite_ext(front_sprite[frame], 1, front_x, bbox_bottom + 1, 2, 2, 0, col, 1);
	}
};
