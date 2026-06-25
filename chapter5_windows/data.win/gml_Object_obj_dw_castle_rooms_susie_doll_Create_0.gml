_throw = true;
_throw_timer = 0;
_thrown = false;
_direction = 1;
_direction_y = 1;
image_xscale = 2;
image_yscale = 2;
_bounce_trigger_right = instance_create(140, 0, obj_trigger);

with (_bounce_trigger_right)
	image_yscale = 40;

_bounce_trigger_left = instance_create(0, 0, obj_trigger);

with (_bounce_trigger_left)
	image_yscale = 50;

_bounce_trigger_top = instance_create(0, 0, obj_trigger);

with (_bounce_trigger_top)
	image_xscale = 20;

_bounce_trigger_bottom = instance_create(0, room_height - 10, obj_trigger);

with (_bounce_trigger_bottom)
	image_xscale = 30;

_bounce_trigger_corner = instance_create(260, 400, obj_trigger);

with (_bounce_trigger_corner)
	image_yscale = 10;

_bounce_trigger_top_corner = instance_create(140, 400, obj_trigger);

with (_bounce_trigger_top_corner)
	image_xscale = 12;
