image_xscale = 2;
image_yscale = 2;
siner = 0;
bust = 0;
effectsprites = [4959, 5618, 3873];

if (palette == 1)
	effectsprites = [8428, 5273, 3462];

if (palette == 2)
	effectsprites = [8428, 5273, 3462];

if (flag > 0) {
	bust = scr_get_bitmask_value(global.flag[flag], flagbit, 1);

	if (bust)
		instance_destroy();
}
