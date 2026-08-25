turnofflayers("DEBUG_ASSETS");

if (scr_debug()) {
	if (keyboard_check(ord("P")))
		global.tempflag[90] = 0.001;

	if (global.tempflag[90] == 0.001) {
		global.tempflag[90] = 0;
		global.plot = 199;
	}
}

if (global.plot >= 200)
	scr_musicer("birds_ch5.ogg", 1);

if (global.plot >= 210)
	layer_set_visible("HIGHLIGHT", false);

con = 0;
timer = 0;
init = 0;
