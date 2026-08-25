r = 128;
g = 128;
scr_lerpvar("image_yscale", 2, 0.5, 4);
scr_script_delayed(function() {
	alarm[1] = 40;
	scr_lerpvar("image_yscale", 0.5, 2, 8);
}, 4);
