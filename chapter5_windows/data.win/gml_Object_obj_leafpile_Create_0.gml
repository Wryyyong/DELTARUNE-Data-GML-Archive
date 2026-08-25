image_xscale = 2;
image_yscale = 2;
siner = 0;
bust = 0;
effectsprites = [4947, 5605, 3863];

if (palette == 1)
	effectsprites = [8412, 5260, 3455];

if (palette == 2)
	effectsprites = [8412, 5260, 3455];

if (flag > 0) {
	bust = scr_get_bitmask_value(global.flag[flag], flagbit, 1);

	if (bust)
		instance_destroy();
}
