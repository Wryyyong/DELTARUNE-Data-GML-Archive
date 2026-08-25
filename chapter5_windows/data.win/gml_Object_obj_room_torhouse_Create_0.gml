con = -1;
_times_talked = 0;
npc_animate = false;
npc_animate_target = -4;
_chairiel_marker = -4;
var recruited = scr_enemyrecruitcheck("sha");
layer_set_visible("ASSETS_WINDOWS", recruited);

if (global.plot >= 5) {
	if (!scr_sideb_active()) {
		var lw02_event = instance_create(0, 0, obj_ch5_LW02);
	} else {
		with (obj_musicer_gen)
			instance_destroy();

		snd_free_all();
		_chairiel_marker = scr_marker(422, 106, spr_chairiel);

		with (_chairiel_marker)
			scr_depth();

		var chairiel_readable = instance_create(_chairiel_marker.x + 10, _chairiel_marker.y + 14, obj_readable_room1);

		with (chairiel_readable)
			extflag = "w_torhouse_chairiel";

		var chairiel_solid = instance_create(_chairiel_marker.x, _chairiel_marker.y + 26, obj_solidblockLight);

		with (chairiel_solid)
			image_xscale = 3;

		var toast_marker = scr_marker(273, 182, spr_honey_toast);

		with (toast_marker)
			depth = 6000;

		var toast_readable = instance_create(280, 200, obj_readable_room1);

		with (toast_readable)
			extflag = "torhouse_toast";

		var toaster_readable = instance_create(312, 116, obj_readable_room1);

		with (toaster_readable) {
			extflag = "torhouse_toaster";
			image_xscale = 1.473684;
		}
	}
} else {
	chariel_npc = instance_create(422, 106, obj_npc_room);

	with (chariel_npc)
		scr_depth();
}

var fridge_readable = instance_create(200, 128, obj_readable_room1);

with (fridge_readable) {
	extflag = "torhouse_fridge";
	image_xscale = 1.4;
	image_yscale = 1.2;
}

var sink_readable = instance_create(232, 116, obj_readable_room1);

with (sink_readable) {
	extflag = "torhouse_sink";
	image_xscale = 1.6;
	image_yscale = 1;
}

var stove_readable = instance_create(272, 116, obj_readable_room1);

with (stove_readable) {
	extflag = "torhouse_stovetop";
	image_xscale = 1.4;
	image_yscale = 1;
}

var phone_readable = instance_create(376, 140, obj_readable_room1);

with (phone_readable) {
	extflag = "torhouse_phone";
	image_xscale = 1;
	image_yscale = 1;
}

var book_readable = instance_create(577, 189, obj_readable_room1);

with (book_readable) {
	extflag = "torhouse_books";
	image_xscale = 1;
	image_yscale = 1;
}

var trash_readable = instance_create(344, 136, obj_readable_room1);

with (trash_readable) {
	extflag = "torhouse_trash";
	image_xscale = 1;
	image_yscale = 1;
}

var tv_marker = scr_marker(472, 85, spr_torhouse_tv_cover);
tv_marker.depth = 98670;
var tv_readable = instance_create(480, 132, obj_readable_room1);

with (tv_readable) {
	extflag = "torhouse_tv_stand";
	image_xscale = 1.6;
	image_yscale = 1;
}

if (scr_tenna_alt_plot()) {
	var tv_broken = scr_marker(478, 86, spr_tv_broken_no_stand_more);
	tv_broken.depth = tv_marker.depth - 10;
	tv_broken.sprite_index = spr_tv_broken_no_stand_more;

	with (tv_readable)
		extflag = "torhouse_tv";
}

show_convo = function(arg0, arg1 = 0) {
	var _extflag = arg0;

	if (scr_sideb_active()) {
		if (string_pos("w_torhouse_", arg0) == 0)
			_extflag = "torhouse_weird";
	}

	_times_talked = arg1;
	npc_animate = false;
	npc_animate_target = -4;

	switch (_extflag) {
		case "torhouse_fridge":
			con = 10;
			break;

		case "torhouse_sink":
			con = 20;
			break;

		case "torhouse_phone":
			con = 30;
			break;

		case "torhouse_tv":
			con = 40;
			break;

		case "torhouse_tv_stand":
			con = 45;
			break;

		case "torhouse_stovetop":
			con = 50;
			break;

		case "torhouse_books":
			con = 60;
			break;

		case "torhouse_trash":
			con = 70;
			break;

		case "torhouse_weird":
			con = 80;
			break;

		case "w_torhouse_chairiel":
			con = 90;

			if (_times_talked > 0)
				con = 92;

			npc_animate = true;
			npc_animate_target = _chairiel_marker;
			break;
	}
};
