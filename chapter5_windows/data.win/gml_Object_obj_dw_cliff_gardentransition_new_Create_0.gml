layer_set_visible("DEBUG_ASSETS", 0);

if (scr_debug())
	scr_setparty(1, 1);

if (global.plot <= 300)
	obj_parallax_cliffs.suny = 0;

fromscene = global.entrance == 100;

if (fromscene)
	global.entrance = 0;

con = 0;
timer = 0;
init = 0;
scr_addtosunshadows(475);
dashjump_height_changed = 0;
dashjump_landingY = 1540;
