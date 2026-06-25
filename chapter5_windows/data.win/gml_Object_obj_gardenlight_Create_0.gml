tile_layers = [layer_get_id("GRASS")];
tile_radius = 3;
fade_state = 0;
opacity_value = 0;

if (start_active)
	opacity_value = 1;

tilemaps = [];

for (var _layer = 0; _layer < array_length(tile_layers); _layer++)
	array_push(tilemaps, scr_layer_tilemap_get_id_fixed(tile_layers[_layer]));

follow = -4;
