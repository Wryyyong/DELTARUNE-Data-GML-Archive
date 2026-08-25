con = -1;
customcon = 0;
times_talked = 0;
rudy_no_lights = -4;
var ladder_marker = scr_marker(570, 122, spr_town_hall_ladder);

with (ladder_marker)
	scr_depth();

if (scr_flag_get(1324) == 1) {
	rudy_npc = scr_marker(562, 80, spr_rudy_festival_ladder);

	with (rudy_npc) {
		image_speed = 0.1;
		depth = 100000;
	}

	rudy_no_lights = scr_marker(rudy_npc.x, rudy_npc.y, spr_rudy_festival_ladder_no_lights);
	rudy_no_lights.depth = 3990;
	rudy_no_lights.image_speed = 0.1;
	var target = rudy_no_lights;

	with (ladder_marker)
		scr_stickto(target, 100000);

	var rudy_readable = instance_create(rudy_npc.x + 4, rudy_npc.y + 80, obj_readable_room1);

	with (rudy_readable) {
		extflag = "rudy_npc";
		image_xscale = 1.5;
	}
} else if (scr_sideb_active()) {
	with (ladder_marker)
		visible = false;

	rudy_npc = scr_marker(557, 122, spr_rudy_festival_ladder_sitting);

	with (rudy_npc) {
		image_speed = 0.03;
		scr_depth();
	}

	var rudy_readable = instance_create(rudy_npc.x + 8, rudy_npc.y + 30, obj_readable_room1);

	with (rudy_readable)
		extflag = "rudy_npc_w";

	var rudy_block = instance_create(rudy_npc.x, rudy_npc.y + 40, obj_solidblockLight);
}

show_convo = function(arg0, arg1) {
	times_talked = arg1;

	switch (arg0) {
		case "rudy_npc":
			con = 10;
			break;

		case "rudy_npc_w":
			con = 30;

			if (times_talked > 0)
				con = 35;

			break;
	}
};
