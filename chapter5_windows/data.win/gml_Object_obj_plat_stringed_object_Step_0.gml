if (!object_init) {
	object_init = true;
	attached_object = instance_create_depth(x, y, depth - 1, attached_object_index, attached_object_struct);
}

if (!variable_instance_exists(id, "y_plat"))
	exit;

var xprev = x;
var yprev = y;
event_inherited();

if (expired && y > (cameray() + (1.5 * cameraheight())))
	instance_destroy();

if (instance_exists(obj_plat_windcontroller_new)) {
	rope_active = true;

	if ((floor(current_time / 100) % 2) == 1 && is_simulating) {
		var wc = 1421;
		add_force(lengthdir_x(0.15, wc.winddirection), lengthdir_y(0.15, wc.winddirection));
		rope_active = true;
	}
}

if (!broken && array_get(scr_platswap_yscale(), 0) > 0.9 && point_distance(xprev, yprev, x, y) > 6) {
	with (attached_object)
		scr_afterimage().image_alpha = 0.2;
}

image_angle = 90 + point_direction(nodes[(nodecount * 4) - 8], nodes[(nodecount * 4) - 7], nodes[(nodecount * 4) - 4], nodes[(nodecount * 4) - 3]);

if (instance_exists(attached_object)) {
	attached_object.x = x;
	attached_object.y = y;

	if (trace_image_angle)
		attached_object.image_angle = image_angle + image_angle_offset;
	else
		attached_object.image_angle = image_angle_offset;

	attached_object.depth = depth - 1;

	if (attached_object.object_index == obj_slashpusher) {
		attached_object.anchorx = attached_object.x;
		attached_object.anchory = attached_object.y;
		attached_object.lerptimer = 32;
	}
}
