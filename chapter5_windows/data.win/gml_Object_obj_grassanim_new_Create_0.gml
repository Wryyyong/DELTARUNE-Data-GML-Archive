tilemap = scr_layer_tilemap_get_id_fixed(layer_get_id(layername));
tmwidth = tilemap_get_width(tilemap);
tmheight = tilemap_get_height(tilemap);
tile_size = tilemap_get_tile_width(tilemap);
anim_length = 9;
tile_row_length = 8;

if (tilemap_get_tileset(tilemap) == 17)
	tile_row_length = 8;

anim = 0;
anim_speed = 0.2;
anim_indices = [0, 1, 2, 3, 0, 0, 0, 0, 0, 0, 0];
windblowmode = false;
