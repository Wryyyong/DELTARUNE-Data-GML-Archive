for (var i = 0; i < array_length(umbrellas); i++) {
	with (umbrellas[i]) {
		if (myinteract == 3) {
			flyaway();
			instance_destroy();
		}
	}
}

with (chest) {
	if (myinteract == 3) {
		flyaway();
		instance_destroy();
	}
}

with (shine) {
	if (myinteract == 3) {
		global.interact = 1;
		var itemgetstring = scr_itemget_anytype_text(34, "armor");
		scr_speaker("no_name");
		msgsetsubloc(0, "* (Where once was a chest^1, you found \\cY~1\\cW.)/", itemname, "obj_dw_cliff_netskieclimb_behind_slash_Step_0_gml_34_0");
		msgnext(itemgetstring);
		d_make();

		with (marker)
			killme = true;

		if (noroom == 0) {
			global.flag[1833] = 1;
			myinteract = 999;
		} else {
			myinteract = 4;
		}
	}

	if (myinteract == 4 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;

		with (marker)
			killme = false;
	}

	if (myinteract == 999 && !d_ex()) {
		snd_play(snd_item);
		global.interact = 0;
		instance_destroy();
	}
}
