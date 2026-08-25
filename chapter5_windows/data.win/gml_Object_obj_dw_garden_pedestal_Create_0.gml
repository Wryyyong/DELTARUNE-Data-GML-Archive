layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("CUTSCENE_MARKERS", 0);
con = 0;
timer = 0;
init = 0;

if (global.flag[1413] == 1)
	event_user(0);

do_interact = function() {
	if (global.flag[1413] == 0) {
		global.interact = 1;
		con = 1;
		global.flag[1413] = 1;
	}
};
