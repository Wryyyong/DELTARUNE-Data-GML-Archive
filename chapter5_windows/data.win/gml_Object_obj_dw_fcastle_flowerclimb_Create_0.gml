layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
introcon = 0;
introtimer = 0;
towery = -4;
last_area = 0;
kris_marker = -4;
cy = 0;

start_pan = function() {
	cy = array_get(scr_cameraideal(obj_mainchara.x, obj_mainchara.y), 1);

	with (obj_mainchara)
		cutscene = 1;

	introcon = 1;
	introtimer = 0;

	with (obj_mainchara)
		x = -300;

	scr_losechar();

	with (obj_caterpillarchara)
		instance_destroy();
};
