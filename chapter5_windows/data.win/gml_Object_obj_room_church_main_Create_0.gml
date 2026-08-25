var organ_readable = instance_create(360, 150, obj_readable_room1);

with (organ_readable) {
	extflag = "organ";
	image_xscale = 5;
}

var door_top = instance_create(530, 140, obj_readable_room1);

with (door_top)
	extflag = "door_top";

var light_vfx = instance_create(0, 0, obj_bg_church_light);
