con = -1;
customcon = 0;
npc_animate = false;
npc_animate_target = -4;
_bg = instance_create(0, 0, obj_room_castle_music_bg);
_top_chef = scr_dark_marker(280, 100, spr_topchef);

with (_top_chef)
	scr_depth();

var counter = scr_dark_marker(196, 177, bg_castle_town_music_shop_counter);
counter.depth = _top_chef.depth - 10;
_readable = instance_create(287, 185, obj_readable_room1);

with (_readable) {
	extflag = "music_shop";
	image_xscale = 4;
	image_yscale = 2;
}

show_convo = function(arg0) {
	npc_animate = false;
	npc_animate_target = -4;

	switch (arg0) {
		case "music_shop":
			con = 0;

			if (scr_flag_get(253) == 1 && !scr_itemcheck_inventory_and_pocket(7))
				con = 20;

			npc_animate = true;
			npc_animate_target = _top_chef;
			break;
	}
};
