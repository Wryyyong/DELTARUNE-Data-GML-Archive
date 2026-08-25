mask_index = spr_growtangle_containment;
image_xscale = 2;
image_yscale = 2;
scroll_speed = -2;
scroll_speed_goal = -2;
scroll_speed_change = 1;
angle = 90;
angle_speed = 0;
angle_speed_goal = choose(1, 1);
angle_speed_change = 0.005;
seth_counter = 0;
alarm[0] = 20;
alarm[1] = 40;
alarm[2] = 100;
alarm[3] = 30;
alarm[4] = 50;

with (instance_create(x, y, obj_omega_book)) {
	xoff = -112;
	yoff = 42.5;
}

with (instance_create(x, y, obj_omega_book)) {
	xoff = -112;
	yoff = -42.5;
}

with (instance_create(x, y, obj_omega_book)) {
	xoff = -112;
	yoff = -127.5;
}

with (instance_create(x, y, obj_omega_book)) {
	xoff = -112;
	yoff = 127.5;
}

with (instance_create(x, y, obj_omega_book)) {
	xoff = -112;
	yoff = -212.5;
}

with (instance_create(x, y, obj_omega_book)) {
	xoff = -112;
	yoff = 212.5;
}

with (instance_create(x, y, obj_omega_book)) {
	xoff = 113;
	yoff = 72.5;
	image_xscale = -1;
}

with (instance_create(x, y, obj_omega_book)) {
	xoff = 113;
	yoff = -12.5;
	image_xscale = -1;
}

with (instance_create(x, y, obj_omega_book)) {
	xoff = 113;
	yoff = -97.5;
	image_xscale = -1;
}

with (instance_create(x, y, obj_omega_book)) {
	xoff = 113;
	yoff = 157.5;
	image_xscale = -1;
}

with (instance_create(x, y, obj_omega_book)) {
	xoff = 113;
	yoff = -182.5;
	image_xscale = -1;
}

with (instance_create(x, y, obj_omega_book)) {
	xoff = 113;
	yoff = 242.5;
	image_xscale = -1;
}

with (obj_omega_book) {
	x = obj_growtangle.x + (xoff * dsin(other.angle)) + (yoff * dcos(other.angle));
	y = (obj_growtangle.y + (xoff * dcos(other.angle))) - (yoff * dsin(other.angle));
	image_angle = other.angle - 90;
	image_alpha = 0;
}

side_bias = function() {
	var left = 0;
	var right = 0;

	with (obj_omega_book_word) {
		if (side)
			right++;
		else
			left++;
	}

	if (right > 1 && right > left)
		return 0;

	if (left > 1 && left > right)
		return 2;

	return 1;
};
