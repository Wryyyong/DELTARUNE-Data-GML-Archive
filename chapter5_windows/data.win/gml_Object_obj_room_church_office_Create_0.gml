var pitcher_readable = instance_create(84, 170, obj_readable_room1);

with (pitcher_readable)
	extflag = "pitcher";

var drinks_readable = instance_create(182, 122, obj_readable_room1);

with (drinks_readable) {
	extflag = "drinks";
	image_yscale = 1.8;
}

var cupboard_readable = instance_create(38, 140, obj_readable_room1);

with (cupboard_readable) {
	extflag = "cupboard";
	image_yscale = 2;
}

var books_readable = instance_create(40, 80, obj_readable_room1);

with (books_readable) {
	extflag = "books";
	image_xscale = 2;
	image_yscale = 2;
}

var plaque_readable = instance_create(135, 70, obj_readable_room1);

with (plaque_readable) {
	extflag = "plaque";
	image_xscale = 1;
	image_yscale = 1;
}

var hanging_readable = instance_create(170, 70, obj_readable_room1);

with (hanging_readable) {
	extflag = "hanging";
	image_xscale = 1;
	image_yscale = 1;
}

instance_create(0, 0, obj_church_office_light);
