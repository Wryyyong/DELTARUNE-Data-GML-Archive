layer_set_visible("DEBUG_ASSETS", 0);

if (scr_debug())
	scr_setparty(1, 1);

con = 0;
timer = 0;
init = 0;

if (global.plot >= 405) {
	with (obj_border_controller)
		hide_border(1/30);
}
