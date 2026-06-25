var _left = ripple_start div tile_size;
var _top = 0;
var _right = min(ripple_start + 800, room_width) div tile_size;
var _bottom = room_height div tile_size;
var frame = round(clamp(lerp(-1, total_frames, array_get(scr_platswap_yscale(), 0)), 0, total_frames - 1));

for (var xx = _left; xx < _right; xx++) {
	for (var yy = _top; yy < _bottom; yy++) {
		var _data = tilemap_get(tilemap, xx, yy);

		if (_data > 0) {
			var _rowStart = (_data div tile_row_length) * tile_row_length;
			var _idx = (_data % horizontal_spacing) - 1;
			var _min = 1 + _rowStart;
			var _max = 1 + tile_row_length + _rowStart;

			if ((_data + 1) >= _min && (_data + 1) <= _max)
				tilemap_set(tilemap, _min + _idx + (frame * horizontal_spacing), xx, yy);
		}
	}
}

ripple_start += 800;

if (ripple_start < room_width)
	alarm[2] = 1;
else
	scr_plat_set_floortex_dirty();
