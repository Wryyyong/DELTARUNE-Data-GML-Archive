con = -1;
customcon = 0;
npc_animate = false;
sans_npc = scr_marker(120, 90, spr_sans_d);

with (sans_npc)
	scr_depth();

var stall_readable = instance_create(105, 111, obj_readable_room1);

with (stall_readable) {
	extflag = "ferris_sans";
	image_xscale = 2;
}

var ferris_marker = scr_marker_ext(70, -110, spr_festival_ferriswheel_1);

with (ferris_marker) {
	scr_depth();

	if (scr_flag_get(1324) == 2)
		image_index = 1;
}

var collider = instance_create(80, 50, obj_solidblockLight);

with (collider) {
	image_xscale = 9;
	image_yscale = 2;
}

blackall = scr_dark_marker(-10, -10, spr_pixel_white);
blackall.image_xscale = 999;
blackall.image_yscale = 999;
blackall.depth = 100;
blackall.image_blend = c_black;
blackall.image_alpha = 0;
diner_song = [];

show_convo = function(arg0) {
	switch (arg0) {
		case "ferris_sans":
			if (scr_flag_get(1759) == 0) {
				var sans_event = instance_create(0, 0, obj_town_sans);

				with (sans_event)
					show_convo();
			} else {
				con = 10;

				if ((scr_flag_get(1352) > 0 && scr_flag_get(1352) < 4 && scr_flag_get(1353) != 1 && scr_flag_get(1353) != 2) || scr_flag_get(1356) > 0 || scr_flag_get(1355) > 0)
					con = 50;
			}

			break;
	}
};
