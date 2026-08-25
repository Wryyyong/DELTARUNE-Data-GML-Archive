if (!i_ex(collision))
	exit;

if (disableflag >= 0) {
	if (global.flag[disableflag] > 0)
		image_index = 1;
}

if (disableplot >= 0) {
	if (global.plot >= disableplot)
		image_index = 1;
}

if (image_index == 1)
	instance_destroy(collision);
