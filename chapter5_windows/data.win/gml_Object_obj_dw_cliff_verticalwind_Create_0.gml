layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;

if (global.plot < 350) {
	global.start_in_platmode = 1;
	global.interact = 1;
} else {
	con = 9;
}

scr_setup_wind(-1, -1);
layid = layer_get_id("BGLedge");
