con = -1;
flush = 0;
specflush = 0;
var cupboard_readable = instance_create(198, 116, obj_readable_room1);

with (cupboard_readable) {
	extflag = "torbathroom_cupboard";
	image_xscale = 1;
	image_yscale = 1;
}

var toilet_readable = instance_create(170, 116, obj_readable_room1);

with (toilet_readable) {
	extflag = "torbathroom_toilet";
	image_xscale = 1;
	image_yscale = 1;
}

var shower_readable = instance_create(116, 124, obj_readable_room1);

with (shower_readable) {
	extflag = "torbathroom_shower";
	image_xscale = 2.1;
	image_yscale = 1;
}

show_convo = function(arg0) {
	if (scr_sideb_active())
		arg0 = "torbathroom_weird";

	switch (arg0) {
		case "torbathroom_toilet":
			con = 10;
			break;

		case "torbathroom_cupboard":
			con = 20;
			break;

		case "torbathroom_shower":
			con = 30;
			break;

		case "torbathroom_weird":
			con = 40;
			break;
	}
};
