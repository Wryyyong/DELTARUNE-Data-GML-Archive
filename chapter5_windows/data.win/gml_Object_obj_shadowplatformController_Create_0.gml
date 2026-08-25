lay = "PLATFORMSHADOWS";
layer_set_visible(lay, false);
layer_set_visible("PLATFORMPRESHADOWS", false);
var gridlocation = findspriteinfo(spr_pt1, lay);
loc = {
	x: gridlocation.x,
	y: gridlocation.y
};
bell = scr_makenpc_fromasset(findsprite(spr_starwalker_offswitch_b, lay));

with (bell) {
	issolid = false;

	with (marker) {
		scr_depth();
		depth -= 50;
	}
}

abandon_focus = false;
init = 0;
static_shapes = [];
number_of_platforms = 0;
u_texture = shader_get_sampler_index(shd_texscroll_ext, "scroll_tex");
texture_lines = sprite_get_texture(spr_vfx_diagonal_lines, 0);
u_time = shader_get_uniform(shd_texscroll_ext, "time");
u_uvs = shader_get_uniform(shd_texscroll_ext, "uvs");
u_speed = shader_get_uniform(shd_texscroll_ext, "speed");
s_uvs = sprite_get_uvs(spr_vfx_diagonal_lines, 0);
hbuff = 0;
vbuff = 0;
shape = [];
resetcon = 0;
resettimer = 0;
plat_alpha = 1;
alpha_siner = 0;
refresh_blocks = true;

updateBitmask = function() {
	scr_debug_print("updateBitmask()");
	var xArray = [];
	var yArray = [];

	for (var i = 0; i < number_of_platforms; i++) {
		array_push(xArray, shape[i].x + hbuff);
		array_push(yArray, shape[i].y + vbuff);
	}

	var xbit = scr_array_to_bitmask(xArray, 5);
	var ybit = scr_array_to_bitmask(yArray, 5);
	global.flag[x_flag] = xbit;
	global.flag[y_flag] = ybit;
	show_debug_message_concat(global.flag[x_flag], "|", global.flag[y_flag]);
};

loadBitmask = function() {
	var _xbit = scr_bitmask_to_array(global.flag[x_flag], number_of_platforms, 5);
	var _ybit = scr_bitmask_to_array(global.flag[y_flag], number_of_platforms, 5);
	return {
		xbit: _xbit,
		ybit: _ybit
	};
	show_debug_message_concat(xbit, ybit);
};

var preshad = findsprite_layer("PLATFORMPRESHADOWS");
preshadows = [];

for (var i = 0; i < array_length(preshad); i++) {
	var spr = scr_marker_fromasset(preshad[i]);
	spr.visible = false;
	array_push(preshadows, spr);
}

targeted = 0;
using = -1;
gcam = findspriteinfo(spr_debug_cameraregionpreview, lay);
gcam.botlimit = gcam.y + 80;
gcam.toplimit = gcam.y - 200;
camreset = false;
camfocus = false;
siner = 0;
timer = 0;
con = 0;

generate_collider = function(arg0, arg1, arg2, arg3, arg4) {
	ds_list_clear(arg0);
	collision_rectangle_list(arg1, arg2, arg1 + (arg3 * 40), arg2 + (arg4 * 40), obj_plat_fusumawall, false, true, arg0, false);

	for (var i2 = 0; i2 < ds_list_size(arg0); i2++) {
		var v = ds_list_find_value(arg0, i2);

		if (v.destroyed)
			continue;

		if (v.far_background)
			continue;

		var col_width = arg3 * 40;
		var col_height = arg4 * 40;
		var col_left = arg1;
		var col_top = arg2;

		if (v.bbox_left > col_left) {
			col_width -= abs(v.bbox_left - col_left);
			col_left = v.bbox_left;
		}

		if (v.bbox_right < (col_left + col_width))
			col_width -= abs(v.bbox_right - (col_left + col_width));

		if (v.bbox_top > col_top) {
			col_height -= abs(v.bbox_top - col_top);
			col_top = v.bbox_top;
		}

		if (v.bbox_bottom < (col_top + col_height))
			col_height -= abs(v.bbox_bottom - (col_top + col_height));

		if (col_width > 5 && col_height > 5) {
			var is_block = arg4 > 0.5;
			var block = instance_create(col_left, col_top, is_block ? obj_plat_block : obj_plat_floor);

			with (block) {
				if ((y % 10) == 0)
					y += 4;

				image_xscale = col_width / 40;

				if (is_block)
					image_yscale = col_height / 40;
				else
					image_yscale = 1;

				visible = false;

				if (v.has_hook)
					extflag = "shadowplatform_malleable";
				else
					extflag = "shadowplatform";

				if (v.has_hook && y >= (v.y + v.hook_y_offset))
					mask_index = spr_plat_blankmask;
			}
		}
	}
};

if (!instance_exists(obj_tutorial_text))
	instance_create(0, 0, obj_tutorial_text);
