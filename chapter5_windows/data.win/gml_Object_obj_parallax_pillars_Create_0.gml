lay1 = scr_parallax_background_distance_vtile(6125, plain_pillars, 0, 0, 1, 16043000, 60);
lay2 = scr_parallax_background_distance_vtile(1812, plain_pillars, 0, 0, 1, 16048000, 200);

if (plant_mode) {
	lay_leaf_1 = scr_parallax_background_distance(5824, 0, 1, -110, 1, 16044000, 120, 0, undefined, undefined, undefined);
	lay_leaf_2 = scr_parallax_background_distance(7588, 0, 1, -120, 1, 16045000, 160, 0, undefined, undefined);
	lay_leaf_3 = scr_parallax_background_distance(4987, 0, 1, -76, 1, 16049000, 250, 0, undefined, undefined);
}

image_alpha = 0;

set_visible = function(arg0) {
	visible = arg0;
	layer_set_visible(lay1.layerid, arg0);
	layer_set_visible(lay2.layerid, arg0);
	layer_set_visible(lay_leaf_1.layerid, arg0);
	layer_set_visible(lay_leaf_2.layerid, arg0);
	lay1.visible = arg0;
	lay2.visible = arg0;
	lay_leaf_1.visible = arg0;
	lay_leaf_2.visible = arg0;
};
