var n = 1;

for (i = 0; i < 8; i++) {
	o = instance_create(x, (y - 16) + (i * 4), obj_dashbar_part);
	o.image_xscale = n;
	o.image_yscale = n;
	n = -n;

	with (o)
		motion_set(irandom_range(-15, 15), random_range(6, 10));

	o = instance_create(x, (y - 16) + (i * 4), obj_dashbar_part);
	o.image_xscale = n;
	o.image_yscale = n;
	n = -n;

	with (o)
		motion_set(irandom_range(-15, 15), random_range(6, 10));
}

for (i = 0; i < 8; i++) {
	o = instance_create(x + 4, (y - 16) + (i * 4), obj_dashbar_part);
	o.image_xscale = n;
	o.image_yscale = n;
	n = -n;

	with (o)
		motion_set(irandom_range(-15, 15), random_range(6, 10));

	o = instance_create(x + 4, (y - 16) + (i * 4), obj_dashbar_part);
	o.image_xscale = n;
	o.image_yscale = n;
	n = -n;

	with (o)
		motion_set(irandom_range(-15, 15), random_range(6, 10));
}

global.inv += 15;

with (obj_heart) {
	dash_h += 1;
	alarm[0] = 1;
}

instance_destroy();
