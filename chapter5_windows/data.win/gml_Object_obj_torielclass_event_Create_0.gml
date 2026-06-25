global.facing = 0;

if (scr_flag_get(1324) == 0) {
	var sunset = scr_marker(0, 0, spr_torielclass_sunsetoverlay);

	with (sunset) {
		image_alpha = 0.4;
		depth = 2000;
	}
}

var desk_obj = scr_marker(200, 65, spr_torielclass_flowers);
obj[0] = scr_marker(126, 63, spr_torieldesk);
obj[1] = scr_marker(107, 116, spr_smalldesk);
obj[2] = scr_marker(158, 116, spr_smalldesk);
obj[3] = scr_marker(208, 116, spr_smalldesk);
obj[4] = scr_marker(107, 145, spr_smalldesk);
obj[5] = scr_marker(158, 145, spr_smalldesk);
obj[6] = scr_marker(208, 145, spr_smalldesk);
obj[7] = scr_marker(261, 174, spr_torielclass_chairs);

for (var i = 0; i < array_length(obj); i += 1) {
	with (obj[i])
		scr_depth();
}

desk_obj.depth = obj[0].depth - 10;
