layers = [];

add_layer = function(arg0, arg1, arg2, arg3) {
	array_push(layers, {
		sprite_index: arg0,
		width: sprite_get_width(arg0),
		x: arg1,
		y: arg2,
		hspeed: arg3
	});
};

var _focal = -26;
add_layer(6635, 0, 240, 0.04);
add_layer(5778, 0, -40, 0.08);
add_layer(5548, 0, _focal + 216, 0);
add_layer(8320, 0, _focal + 232, 0.02);
add_layer(5783, 0, _focal + 240, 0.03);
add_layer(6384, 0, _focal + 250, 0.045);
add_layer(4174, 0, _focal + 260, 0.065);
add_layer(3182, 0, _focal + 280, 0.09);
add_layer(1602, 0, _focal + 300, 0.12);
add_layer(5505, 0, _focal + 330, 0.18);
add_layer(988, 0, _focal + 370, 0.23);
moving_layers = instance_create_depth(0, 0, depth - 1, obj_parallax_cliffs_moving_layers);
moving_layers.daddy = id;
lay_sun = instance_create_depth(320, 280, depth - 2, obj_parallax_cliffs_sunlayer);
sun_glow_markers = [];

for (var i = 0; i < 2; i++) {
	var marker = instance_create(0, 0, obj_marker_fancy);
	marker.sprite_index = spr_sunrise_back_sun;
	marker.depth = depth - 1;
	marker.image_alpha = 0.35;
	marker.image_xscale = 1 + (0.1 * (i + 1));
	marker.image_yscale = 1 + (0.1 * (i + 1));
	marker.start_xscale = marker.image_xscale;
	marker.start_yscale = marker.image_yscale;
	marker.start_alpha = marker.image_alpha;
	array_push(sun_glow_markers, marker);
	marker.visible = 0;
}

sun_glow_markers_arraysize = array_length(sun_glow_markers);
_layercount = array_length(layers);

with (obj_parallax_cliffs_moving_layers_back)
	visible = false;

with (obj_parallax_cliffs_moving_layers)
	visible = false;
