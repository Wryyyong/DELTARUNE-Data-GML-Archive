con = -1;
npc_animate = false;
npc_animate_target = -4;
shine = -4;
remove_shine = false;
var show_shine = false;
var pending_items = scr_get_cliff_items();

if (array_length(pending_items) > 0) {
	scr_flag_set(1375, 0);
	show_shine = true;
}

var hole = scr_marker(281, 200, spr_darkwest_hole);

with (hole)
	scr_depth();

cliff_readable = instance_create(300, 240, obj_readable_room1);
cliff_readable.image_xscale = 2;
cliff_readable.image_yscale = 2;
cliff_readable.extflag = "cliffs_hole";

if (show_shine) {
	shine = scr_marker(320, 235, spr_shine);
	shine.image_speed = 0.1;
	shine.image_xscale = 2;
	shine.image_yscale = 2;
	shine.depth = hole.depth - 10;
	cliff_readable.extflag = "cliff_items";
}

_elegance_npc = scr_dark_marker(231, 233, spr_npc_mrelegance);

with (_elegance_npc)
	scr_depth();

_elegance_readable = instance_create(_elegance_npc.x + 10, _elegance_npc.y + 20, obj_readable_room1);

with (_elegance_readable) {
	extflag = "cliffs_elegance";
	image_xscale = 2;
	image_yscale = 2;
}

_elegance_collision = instance_create(_elegance_npc.x + 10, _elegance_npc.y + 20, obj_solidblockDark);
_tree_npc = scr_dark_marker(188, 230, spr_dw_pine_tree);

with (_tree_npc)
	scr_depth();

_tree_readable = instance_create(_tree_npc.x + 4, _tree_npc.y + 20, obj_readable_room1);

with (_tree_readable) {
	extflag = "cliffs_tree";
	image_xscale = 2;
	image_yscale = 2;
}

_tree_collision = instance_create(_tree_npc.x, _tree_npc.y + 20, obj_solidblockDark);

show_convo = function(arg0, arg1) {
	npc_animate = false;
	npc_animate_target = -4;

	switch (arg0) {
		case "cliffs_elegance":
			con = 10;

			if (arg1 >= 1)
				con = 15;

			npc_animate = true;
			npc_animate_target = _elegance_npc;
			break;

		case "cliffs_tree":
			con = 20;

			if (arg1 >= 1)
				con = 25;

			npc_animate = true;
			npc_animate_target = _elegance_npc;
			break;

		case "cliffs_hole":
			con = 30;
			break;
	}
};
