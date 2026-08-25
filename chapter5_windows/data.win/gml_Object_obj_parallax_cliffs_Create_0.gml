if (sun_colour > 0)
	sun_colour++;

if (sun_colour != 0 && use_lut) {
	if (!layer_exists("Instances_LUT"))
		layer_create(0, "Instances_LUT");

	lutobject = instance_create_layer(0, 0, "Instances_LUT", obj_lutshader);
	lutobject.set_lut(3);
}

sunx_init = false;
last_camerax = camerax();
pal_index = 0;
trackpos = -1;
music_sun_y_min = 0.45;
music_sun_lerpspeed = 0.008;
track_segment_1 = 13;
track_segment_2 = 46;
track_segment_3 = 77;
last_flowerx = 0;
cliff_pal = 738;

get_fadecolor = function() {
	var basecolor = c_black;

	switch (pal_index) {
		case 0:
			basecolor = #CD4451;
			break;

		case 1:
			basecolor = #422464;
			break;

		case 2:
			basecolor = #458E6C;
			break;

		case 3:
			basecolor = #8F3DC6;
			break;

		case 4:
			basecolor = #FC4435;
			break;

		case 5:
			basecolor = #4A85D3;
			break;

		case 6:
			basecolor = #FFA58A;
			break;

		case 7:
			basecolor = #BC4491;
			break;
	}

	return merge_color(basecolor, c_black, 1 - (0.25 * suny));
};

if (music_mode || non_music_shade_mode) {
	for (var i = 0; i < array_length(cliff_layers); i++) {
		if (layer_exists(cliff_layers[i])) {
			layer_script_begin(cliff_layers[i], scr_cliffcolour_start);
			layer_script_end(cliff_layers[i], scr_cliffcolour_end);
		}
	}
}

horizon_offset_platswap = 40;
horizon_offset_default = 235;
siner = 0;
palette = 3593;
i_pal = shader_get_uniform(shd_palettemapper, "iPalette");
i_idx = shader_get_uniform(shd_palettemapper, "paletteIdx");
i_width = shader_get_uniform(shd_palettemapper, "paletteWidth");
i_height = shader_get_uniform(shd_palettemapper, "paletteHeight");
i_uvs = shader_get_uniform(shd_palettemapper, "iUVs");
i_blend = shader_get_uniform(shd_palettemapper, "iBlend");
layer_begin = scr_sunset_layer_begin;
layer_end = scr_sunset_layer_end;
music_cache = -4;
musname = "";
gradient_layer_index = 0;
timer = 0;
sun_depth = 16037000;
flowerx = 0;
sun_glow_markers = [];
layers = [];
sky = -4;
longgrad = 0;
var n = 0;
var shift = 0;

if (instance_exists(obj_dw_garden_finalplatforming))
	shift = -2800;

struct_bgs = [];

make_struct_bg = function(arg0, arg1, arg2, arg3, arg4, arg5) {
	var d = 0;

	if (arg4 != infinity) {
		d = arg4 / global.parallax_focal_length;
		d = d + 1;
		d = 1 / (d * d);
	}

	arg1 = (arg1 * ((480 - (sprite_get_height(arg0) * 2)) + (d * arg3 * (room_height - 40)))) + (arg5 * (d * arg3));
	var _lay = {
		bgid: arg0,
		xpara: 1 - d,
		ypara: 1 - (d * arg3),
		swidth: sprite_get_width(arg0) * 2,
		x: 0,
		y: 0,
		xoffset: 0,
		yoffset: arg2,
		yorig: arg1
	};
	array_push(struct_bgs, _lay);
};

var _focal = -26;
struct_layer_count = 0;
var y_scaler = (1680 / room_height) * 0.5;
depth = 16036000;
make_struct_bg(5548, 0, 157 + extra_y_offset, y_scaler, infinity, shift);
make_struct_bg(8320, 1, _focal + extra_y_offset, y_scaler, 8000, shift);
make_struct_bg(5783, 1, _focal + extra_y_offset, y_scaler, 4000, shift);
make_struct_bg(6384, 1, _focal + extra_y_offset, y_scaler, 2000, shift);
make_struct_bg(4174, 1, _focal + extra_y_offset, y_scaler, 1000, shift);
make_struct_bg(3182, 1, _focal + extra_y_offset, y_scaler, 600, shift);
make_struct_bg(1602, 1, _focal + extra_y_offset, y_scaler, 400, shift);
make_struct_bg(5505, 1, _focal + extra_y_offset, y_scaler, 250, shift);
make_struct_bg(988, 1, _focal + extra_y_offset, y_scaler, 150, shift);

if (has_castle)
	layers[n++] = scr_parallax_background_distance(7776, 0, 0, 15, 0.8, 16034000, infinity, layer_begin, layer_end, shift);

if (has_cave_walls) {
}

if (has_fountain)
	fountain = scr_marker_ext(0, 0, 7866, 2, 2, 1, 0, 16777215, 16034001, undefined, undefined, 1, 0);

if (has_moving_sky) {
	sky = scr_parallax_background_distance(8242, 0, 0, -50, 0, 16037001, infinity, layer_begin, layer_end, shift);
	sky3 = scr_parallax_background_distance(5101, 0, 0, -50, 0, 16037001, infinity, layer_begin, layer_end, shift);
	sky2 = scr_parallax_background_distance(5778, 0, 0, -50, 0, 16037000, infinity, layer_begin, layer_end, shift);
}

if (dark_flowers)
	layers[n++] = scr_parallax_background_distance(7349, 0, 1, -300, 0.9, 15900000, 20, layer_begin, layer_end, shift);

moving_layers = instance_create_depth(0, 0, sun_depth, obj_parallax_cliffs_moving_layers);
moving_layers.daddy = id;
lay_sun = instance_create_depth(320, 280, sun_depth, obj_parallax_cliffs_sunlayer);

for (var i = 0; i < 2; i++) {
	var marker = instance_create(0, 0, obj_marker);
	marker.sprite_index = spr_parallax_cliffs_sunlayer_base;
	marker.depth = sun_depth + 5;
	marker.image_alpha = 0.35;
	marker.image_speed = 0.25 + (0.1 * i);
	marker.image_xscale = 1 + (0.1 * (i + 1));
	marker.image_yscale = 1 + (0.1 * (i + 1));
	marker.start_xscale = marker.image_xscale;
	marker.start_yscale = marker.image_yscale;
	marker.start_alpha = marker.image_alpha;
	array_push(sun_glow_markers, marker);
	marker.visible = 0;
}

sun_glow_markers_arraysize = array_length(sun_glow_markers);
xstart = 0;
ystart = 0;
image_alpha = 0;
cliff_distance = 166;
var parallax_distance = cliff_distance / global.parallax_focal_length;
parallax_distance = parallax_distance + 1;
parallax_distance = 1 / (parallax_distance * parallax_distance);
speedX = parallax_distance;
speedY = parallax_distance;
sun_visible = true;
cliff_layer = layer_get_id("CLIFFS");

turn_sun_into_fox = function() {
	var xx = camerax() + 320 + (sunx * 200);
	var yy = (((cameray() + 280) - 40) + extra_y_offset) - (suny * 80);
	var fox = instance_create(xx, yy, obj_dw_garden_secretfox);
	fox.fromsun = true;

	with (fox)
		appear(false);
};

restore_sun_from_fox = function(arg0) {
	suny = 0;

	with (arg0)
		instance_destroy();
};

hidden_by_battle = false;

set_visible = function(arg0) {
	visible = arg0;

	with (lay_sun)
		visible = arg0;

	if (arg0) {
		for (var i = 0; i < array_length(cliff_layers); i++) {
			if (layer_exists(cliff_layers[i])) {
				layer_script_begin(cliff_layers[i], scr_cliffcolour_start);
				layer_script_end(cliff_layers[i], scr_cliffcolour_end);
			}
		}
	} else {
		var empty_function = function() {
		};

		for (var i = 0; i < array_length(cliff_layers); i++) {
			if (layer_exists(cliff_layers[i])) {
				layer_script_begin(cliff_layers[i], empty_function);
				layer_script_end(cliff_layers[i], empty_function);
			}
		}
	}

	with (moving_layers)
		visible = arg0;

	for (var i = 0; i < layercount; i++) {
		if (layers[i] != -4) {
			layers[i].visible = arg0;
			layer_set_visible(layers[i].layerid, arg0);
		}
	}

	if (has_cave_walls) {
		layer_set_visible(sky.layerid, arg0);
		sky.visible = arg0;
	}

	if (has_fountain) {
		layer_set_visible(fountain.layerid, arg0);
		fountain.visible = arg0;
	}

	if (has_moving_sky) {
		layer_set_visible(sky.layerid, arg0);
		layer_set_visible(sky2.layerid, arg0);
		sky.visible = arg0;
		sky2.visible = arg0;
	}
};

layercount = array_length(layers);
autoscroll_amt = 0;
autoscroll_speed = 0;
