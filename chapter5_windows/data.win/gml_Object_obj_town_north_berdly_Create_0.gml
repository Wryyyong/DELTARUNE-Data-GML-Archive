con = -1;
customcon = 0;

if (scr_flag_get(1337) == 0)
	con = 0;

berdly_npc = instance_create(1120, 130, obj_npc_room);

with (berdly_npc) {
	extflag = "berdly_npc";

	if (scr_flag_get(1337) > 0) {
		x = 996;
		y = 108;
	}

	sprite_index = (scr_flag_get(457) == 1) ? spr_berdly_walk_down_lw : spr_berdly_walk_down_sling;
	scr_depth();
}

show_convo = function(arg0) {
	switch (arg0) {
		case "berdly_npc":
			var berdly_ok = scr_flag_get(457) == 1;

			if (berdly_ok) {
				con = 10;

				if (scr_flag_get(1338) > 0)
					con = 20;
			} else {
				con = 25;

				if (scr_flag_get(1343) > 0)
					con = 30;
			}

			break;
	}
};
