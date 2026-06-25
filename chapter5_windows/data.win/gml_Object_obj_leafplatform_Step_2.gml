if (!init) {
	floortex = -4;
	walltex = -4;
	init = true;
	var _list = ds_list_create();
	var _num = collision_rectangle_list(bbox_left + 2, bbox_top, bbox_right - 2, bbox_bottom, obj_plat_floortex_Yplat, 0, 0, _list, 0);
	var _offset_obj = -4;

	for (var i = 0; i < _num; i++) {
		if (instance_exists(ds_list_find_value(_list, i))) {
			with (ds_list_find_value(_list, i)) {
				if (x == clamp(x, other.bbox_left, other.bbox_right) && y == clamp(y, other.bbox_top, other.bbox_bottom))
					_offset_obj = id;
			}
		}
	}

	ds_list_destroy(_list);

	if (instance_exists(_offset_obj)) {
		y_plat = _offset_obj.y - (sign(_offset_obj.image_yscale) * abs(_offset_obj.sprite_height));
		force_yplat = true;
	}
}

var ys = scr_platswap_yscale();
y = lerp(y_ow, y_plat, ys[0]);

if (scr_plat_standing_on("kr", plat))
	sink_lerp = scr_approach(sink_lerp, 1, 0.1);
else
	sink_lerp = scr_approach(sink_lerp, 0, 0.1);

var sink = lerp(0, 1, ease_out_back(sink_lerp, 0, 1, 1));
y += (sink * 6);
image_angle = 0.5 * sink * image_xscale;

if (stalk != -4) {
	with (stalk) {
		visible = other.visible;
		x = other.x + (70 * other.image_xscale);
		image_xscale = other.image_xscale / 2;
		image_yscale = 1 - (0.1 * sink);
		y = other.y + 20 + (30 * ys[0]);

		if (!init) {
			init = true;
			scr_plat_wallcast();
			depth += 600;
		}
	}
}

plat.y = y + 52;
var oldmode = mode;

if (instance_exists(obj_platswap))
	mode = obj_platswap.mode;

if (oldmode != mode) {
	if (mode == 1) {
		scr_plat_set_depth_offset(-160);
		scr_plat_depthcast();
	} else {
		scr_depth(self, 160);
	}
}
