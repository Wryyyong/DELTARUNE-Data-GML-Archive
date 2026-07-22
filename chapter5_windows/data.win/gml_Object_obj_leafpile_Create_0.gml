image_xscale = 2;
image_yscale = 2;
siner = 0;
bust = 0;
effectsprites = [4948, 5606, 3864];

if (palette == 1)
	effectsprites = [8413, 5261, 3456];

if (palette == 2)
	effectsprites = [8413, 5261, 3456];

if (flag > 0) {
	bust = scr_get_bitmask_value(global.flag[flag], flagbit, 1);

	if (bust)
		instance_destroy();
}
