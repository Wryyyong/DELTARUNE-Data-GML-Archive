con = -1;
customcon = 0;
npc_animate = false;
npc_animate_target = -4;
times_talked = 0;
var qc_readable = instance_create(545, 123, obj_readable_room1);

with (qc_readable)
	extflag = "diner_qc";

qc_npc = -4;
inn_npc = -4;
vulkin_npc = -4;

if (scr_sideb_active()) {
	qc_readable.image_xscale = 7;
} else {
	qc_npc = scr_marker(qc_readable.x, 103, spr_npc_qc_talk);

	with (qc_npc)
		scr_depth();

	inn_npc = scr_marker(637, 103, spr_npc_innkeep);

	with (inn_npc)
		scr_depth();

	var inn_readable = instance_create(inn_npc.x, inn_npc.y + 20, obj_readable_room1);

	with (inn_readable)
		extflag = "diner_inn";

	child_npc = -4;
	child_readable = -4;

	if (scr_flag_get(1351) == 0) {
		child_npc = scr_marker(662, 120, spr_npc_innkeep_child);

		with (child_npc)
			scr_depth();

		child_readable = instance_create(child_npc.x + 4, child_npc.y + 10, obj_readable_room1);

		with (child_readable)
			extflag = "diner_child";
	}

	vulkin_npc = instance_create(740, 104, obj_npc_room);

	with (vulkin_npc) {
		extflag = "diner_vulkin";
		sprite_index = spr_npc_vulkin;
		scr_depth();
	}

	rabbit_npc = instance_create(336, 92, obj_npc_room_animated);

	with (rabbit_npc) {
		extflag = "diner_rabbit";
		sprite_index = spr_npc_rabbitkid_dance;
		image_speed = 0.2;
		scr_depth();
	}

	rainy_npc = instance_create(307, 97, obj_npc_room_animated);

	with (rainy_npc) {
		extflag = "diner_rainy";
		sprite_index = spr_npc_rainykid;
		image_speed = 0.2;
		scr_depth();
	}

	var puddle_marker = scr_marker(rainy_npc.x, rainy_npc.y + 26, spr_town_puddle);
	puddle_marker.depth = rainy_npc.depth + 10;
}

show_convo = function(arg0, arg1) {
	npc_animate = false;
	npc_animate_target = -4;
	times_talked = arg1;

	switch (arg0) {
		case "diner_qc":
			if (scr_sideb_active()) {
				con = (times_talked == 0) ? 18 : 19;
			} else {
				npc_animate = true;
				npc_animate_target = qc_npc;

				if (scr_flag_get(701) > 0) {
					if (scr_flag_get(1757) == 0)
						con = 5;
					else
						con = 8;
				} else if (scr_flag_get(1757) < 4) {
					con = 10;
				} else {
					con = 15;
				}
			}

			break;

		case "diner_inn":
			con = 20;
			npc_animate = true;
			npc_animate_target = inn_npc;
			break;

		case "diner_child":
			con = 30;
			break;

		case "diner_vulkin":
			con = 40;
			npc_animate = true;
			npc_animate_target = vulkin_npc;

			if (scr_flag_get(1350) > 0)
				con = 45;

			break;

		case "diner_rabbit":
			con = 50;
			break;

		case "diner_rainy":
			con = 60;
			break;
	}
};
