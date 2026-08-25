layers = [];
last_camerax = camerax();
var n = 0;
layers[n++] = scr_parallax_background_distance(2126, 0, 0, 0, 1, 16033000, infinity);
layers[n++] = scr_parallax_background_distance(7162, 0, 0, cloud_offset, 0.3, 16032500, 700);
layers[n++] = scr_parallax_background_distance(6584, 0, 0, cloud_offset, 0.3, 16032000, 500);

if (has_bottom_clouds) {
	layers[n++] = scr_parallax_background(3346, 0, room_height - 480, 35000, 0, 0, undefined, undefined);
	layers[n++] = scr_parallax_background(2347, 0, room_height - 480, 34000, 0, 0, undefined);
}

if (has_panes)
	layers[n++] = scr_parallax_background_distance_vtile(5456, 0, 0, 0, 0.5, 16031000, 50);

get_fadecolor = function() {
	return 4235519;
};

image_alpha = 0;

set_visible = function(arg0) {
	visible = arg0;

	for (var i = 0; i < array_length(layers); i++) {
		if (layers[i] != -4) {
			layers[i].visible = arg0;
			layer_set_visible(layers[i].layerid, arg0);
		}
	}
};
