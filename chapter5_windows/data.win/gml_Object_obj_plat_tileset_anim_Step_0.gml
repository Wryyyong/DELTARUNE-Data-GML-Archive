var _cx = camera_get_view_x(view_camera[0]);
var _cy = camera_get_view_y(view_camera[0]);
var _left = max(0, _cx - 320) div tile_size;
var _top = max(0, _cy - 240) div tile_size;
var _right = min(_left + 16 + 16, room_width div tile_size);
var _bottom = min(_top + 12 + 12, room_height div tile_size);
var mult = 1;
var frame = round(clamp(lerp(-1, total_frames, array_get(scr_platswap_yscale(), 0)), 0, total_frames - 1));

if (lastframe != frame) {
	scr_plat_set_floortex_dirty();
	ripple_start = 0;
	alarm[2] = 2;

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
}

lastframe = frame;
