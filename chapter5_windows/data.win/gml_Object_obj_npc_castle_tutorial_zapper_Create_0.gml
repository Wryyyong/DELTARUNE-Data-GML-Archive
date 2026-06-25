_sprite = scr_dark_marker(x, y, spr_npc_zapper_jump);
_sprite.depth = 98850;
_timer = 0;
_collider = instance_create(x, y + 24, obj_solidblockDark);

with (_collider) {
	image_xscale = 2;
	image_yscale = 3;
}

_readable = instance_create(x + 10, y + 30, obj_readable_room1);

with (_readable) {
	extflag = "tutorial_zapper";
	image_xscale = 3;
	image_yscale = 5;
}
