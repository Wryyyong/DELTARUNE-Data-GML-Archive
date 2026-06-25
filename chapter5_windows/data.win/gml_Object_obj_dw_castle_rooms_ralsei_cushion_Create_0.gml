_timer = 0;
_marker = scr_dark_marker(x, y, spr_dw_castle_ralsei_cushion);

with (_marker)
	depth = 900000;

_collision = instance_create(_marker.x - 26, _marker.y - 24, obj_solidblockDark);
_readable = instance_create(_marker.x - 24, _marker.y - 24, obj_readable_room1);

with (_readable) {
	extflag = "ralseiroom_cushion";
	image_xscale = 2;
	image_yscale = 2;
}

_hit_cushion = false;
_heal_cushion = false;

hit_cushion = function() {
	_hit_cushion = true;
	_timer = 0;
};

heal_cushion = function() {
	_heal_cushion = true;
	_timer = 0;
};
