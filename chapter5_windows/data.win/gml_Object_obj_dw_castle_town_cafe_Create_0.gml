siner = 0;
depth = 999900;
_curtains = instance_create(146, 0, obj_marker_palette);

with (_curtains) {
	sprite_index = spr_dw_castle_cafe_curtain;
	current_palette = 6805;
}

_curtains.depth = 98590;
_cafe_counter = instance_create(665, 110, obj_marker_palette);

with (_cafe_counter) {
	sprite_index = bg_dw_castle_cafe_counter;
	current_palette = 6805;
}

_cafe_counter.depth = 98450;
_icecream = instance_create(140, 245, obj_marker_palette);

with (_icecream) {
	sprite_index = spr_dw_castle_cafe_icecream;
	current_palette = 6805;
	scr_depth();
}

var icecream_collision = instance_create(_icecream.x, _icecream.y + 32, obj_solidblockDark);

with (icecream_collision) {
	image_xscale = 2.4;
	image_yscale = 2;
}

var icecream_readable = instance_create(_icecream.x, _icecream.y, obj_readable_room1);
icecream_readable.extflag = "cafe_icecream";

with (icecream_readable) {
	image_xscale = 4;
	image_yscale = 4;
}
