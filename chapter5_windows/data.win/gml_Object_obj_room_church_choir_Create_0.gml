var closet_readable = instance_create(184, 50, obj_readable_room1);

with (closet_readable) {
	extflag = "closet";
	image_xscale = 1.6;
}

var wardrobe_readable = instance_create(105, 60, obj_readable_room1);

with (wardrobe_readable) {
	extflag = "wardrobe";
	image_xscale = 2;
}

var bells_readable = instance_create(64, 70, obj_readable_room1);

with (bells_readable) {
	extflag = "bells";
	image_xscale = 1.5;
}

var piano_readable = instance_create(60, 130, obj_readable_room1);

with (piano_readable) {
	extflag = "piano";
	image_yscale = 1.4;
}

instance_create(0, 0, obj_church_choir_light);
con = -1;
customcon = 0;
