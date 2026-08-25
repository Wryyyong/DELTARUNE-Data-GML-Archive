tilemap = scr_layer_tilemap_get_id_fixed(layer_get_id(layername));
tmwidth = tilemap_get_width(tilemap);
tmheight = tilemap_get_height(tilemap);
tile_size = tilemap_get_tile_width(tilemap);
anim_length = 9;
tile_row_length = horizontal_spacing * total_frames;
lastframe = 0;
ripple_start = 0;
