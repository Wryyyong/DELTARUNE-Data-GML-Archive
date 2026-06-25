enum e__VW {
	XView,
	YView,
	WView,
	HView,
	Angle,
	HBorder,
	VBorder,
	HSpeed,
	VSpeed,
	Object,
	Visible,
	XPort,
	YPort,
	WPort,
	HPort,
	Camera,
	SurfaceID
}

if (myinteract == 3) {
	if (con == 0) {
		con = 1;
		global.interact = 1;
		global.msc = -99;
		_chosen_area = -4;
		scr_speaker("no_name");
		msgsetloc(0, "* (It's a door.^1)&* (Where will you go?)/%", "obj_shortcut_door_slash_Step_0_gml_15_0");
		var d = d_make();
		d.stay = 3;
	}

	if (con == 1 && !d_ex()) {
		con = 2;
		global.interact = 1;
		_door_list = scr_get_shortcut_doors();
		_chosen_area = -4;
		global.choice = -1;

		for (var i = 0; i < 4; i++)
			global.choicemsg[i] = "";

		for (var i = 0; i < array_length(_door_list); i++) {
			var door = _door_list[i];
			global.choicemsg[i] = door.get_label();
		}

		scr_speaker("no_name");
		msgset(0, "\\C" + string(array_length(_door_list)));
		var d = d_make();
		d.stay = 3;
	}

	if (con == 2 && global.choice != -1) {
		con = 3;
		alarm[4] = 1;

		if (_chosen_area == -4)
			_chosen_area = _door_list[global.choice];

		k_d(3);
	}

	if (con == 4) {
		con = 5;
		global.choice = -1;

		for (var i = 0; i < array_length(_chosen_area.get_options()); i++) {
			var door = array_get(_chosen_area.get_options(), i);
			var door_label = door.is_unlocked() ? door.get_label() : stringsetloc("[Not found]", "obj_shortcut_door_slash_Step_0_gml_63_0");
			var destination = door.get_room_index();

			if (room == destination) {
				door_label = stringsetloc("(Stay here)", "obj_shortcut_door_slash_Step_0_gml_68_0");

				if (global.lang == "ja") {
					if (i == 0)
						scr_choiceradjust(33, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30);

					if (i == 1)
						scr_choiceradjust(undefined, undefined, -8, undefined, undefined, undefined, undefined, undefined, -21);
				}
			}

			global.choicemsg[i] = door_label;
		}

		global.choicemsg[array_length(_chosen_area.get_options())] = stringsetloc("Cancel", "obj_shortcut_door_slash_Step_0_gml_74_0");
		scr_speaker("no_name");
		msgset(0, "\\C4");
		var d = d_make();
		d.stay = 3;
	}

	if (con == 5 && global.choice != -1) {
		if (global.choice >= array_length(_chosen_area.get_options())) {
			con = 1;
			k_d(3);
			exit;
		}

		var chosen_door = array_get(_chosen_area.get_options(), global.choice);

		if (chosen_door.is_unlocked()) {
			con = -1;
			k_d(3);
			door_destination = chosen_door.get_room_index();

			if (room == door_destination) {
				con = 6;
				scr_speaker("no_name");
				msgsetloc(0, "* (Amazingly^1, you are already there.)/%", "scr_text_slash_scr_text_gml_7026_0");
				var d = d_make();
			} else {
				con = 7;
				scr_speaker("no_name");
				msgsetloc(0, "* (The door opened...)/%", "scr_text_slash_scr_text_gml_7030_0");
				var d = d_make();
			}
		} else {
			con = 8;
			scr_speaker("no_name");
			msgsetloc(0, "* (..^1. but^1, the door was not open there.)/%", "obj_shortcut_door_slash_Step_0_gml_123_0");
			var d = d_make();
			d.stay = 3;
		}
	}

	if (con == 6 && !d_ex()) {
		con = 0;
		myinteract = 0;
		global.interact = 0;

		with (obj_mainchara)
			onebuffer = 5;

		exit;
	}

	if (con == 7 && !d_ex()) {
		con = 50;
		myinteract = 0;

		with (obj_mainchara)
			onebuffer = 5;
	}

	if (con == 8 && !d_ex()) {
		con = 4;
		exit;
	}

	if (con == 10) {
		con = 11;
		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* (It's a lone doorframe.^1)&* (But for some reason^1, you can't see through it...)/%", "obj_shortcut_door_slash_Other_10_gml_13_0");
		d_make();
	}

	if (con == 11 && !d_ex()) {
		con = 10;
		myinteract = 0;
		global.interact = 0;

		with (obj_mainchara)
			onebuffer = 5;
	}
}

if (con >= 5) {
	if (con == 50) {
		with (weirdlight)
			instance_destroy();

		con = 51;
		snd_play(snd_dooropen);
		image_index = 1;
	}

	if (con == 51)
		global.interact = 1;

	if (con == 51 && !d_ex()) {
		global.interact = 1;
		con = 52;
		doortimer = 0;
	}

	if (con == 52) {
		doortimer += 1;

		if (doortimer >= 6) {
			with (obj_border_controller)
				hide_border(1);

			snd_free_all();
			snd_play(snd_doorclose);
			dark_marker = scr_dark_marker(__view_get(e__VW.XView, 0) - 10, __view_get(e__VW.YView, 0) - 10, spr_pixel_white);

			with (dark_marker) {
				image_xscale = 700;
				image_yscale = 700;
				depth = -100;
				image_blend = c_black;
			}

			con = 53;
			doortimer = 0;
		}
	}

	if (con == 53) {
		doortimer += 1;

		if (doortimer >= 30) {
			var target_room = door_destination;

			with (obj_border_controller) {
				_border_image_temp_alpha = 1;

				if (target_room == room_dw_garden_aquadash)
					_is_cliff_border = false;

				show_border();
			}

			global.facing = 0;
			con = 54;
			snd_play(snd_dooropen);
			global.interact = 3;
			instance_create(0, 0, obj_persistentfadein);
			global.entrance = 23;
			room_goto(door_destination);
		}
	}
}
