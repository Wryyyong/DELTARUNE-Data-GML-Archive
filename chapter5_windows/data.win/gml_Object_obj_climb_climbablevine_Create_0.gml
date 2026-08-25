con = 0;
timer = 0;
yscale = image_yscale;
depth = 1200000;
relevant_objects = [];

if (openflag >= 0 && global.flag[openflag] > 0) {
	con = 1;
	event_user(1);
} else if (openflag == -1) {
	con = 1;
	event_user(1);
} else {
	image_yscale = 0;
}
