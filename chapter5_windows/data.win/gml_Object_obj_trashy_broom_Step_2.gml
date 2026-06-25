if (i_ex(obj_heart) && !active) {
	active = true;
	visible = true;
	mask_index = sprite_index;
}

if (!i_ex(obj_heart) && active) {
	instance_destroy();
	exit;
}

if (active) {
	if (obj_heart.x != obj_heart.xprevious || obj_heart.y != obj_heart.yprevious)
		angle_goal = point_direction(obj_heart.xprevious, obj_heart.yprevious, obj_heart.x, obj_heart.y);

	angle += scr_anglechange(angle, angle_goal, angle_difference(angle_goal, angle) * 0.2);
	var _extra = sin(global.time * 1.5) * 10 * sweep;
	image_angle = angle + _extra;
	x = obj_heart.x + 10 + lengthdir_x(10, angle + _extra);
	y = obj_heart.y + 10 + lengthdir_y(10, angle + _extra);
}
