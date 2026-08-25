image_xscale = 2;
image_yscale = 2;
fallmode = 0;
name = "";
object = 1200;
sprFall = 356;
sprLand = 355;
set_entity_depth = -4;
depth_type = 0;
offset_origin = 0;
xoff = 0;
yoff = 0;
y_dropshadow = -16;

function predict_dropshadow() {
	var _sprite_index = sprite_index;
	sprite_index = spr_krisd_dark;
	var _xscale = image_xscale;
	image_xscale *= ((sprite_width - 4) / sprite_width);
	var _x = x + 4;
	var _y = max(0, y + (sprite_height / 2));

	while (_y < room_height) {
		_y += 1;
		var _fallcue = instance_place(_x, _y, obj_platswap_fallcue);
		var _solid = instance_place(_x, _y, obj_solidblock);

		if (!_solid && !_fallcue)
			break;
	}

	sprite_index = _sprite_index;
	image_xscale = _xscale;
	y_dropshadow = _y + 56;
}
