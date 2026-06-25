var xprev = x;
var yprev = y;
event_inherited();

if (!broken && array_get(scr_platswap_yscale(), 0) > 0.9 && point_distance(xprev, yprev, x, y) > 6)
	scr_afterimage().image_alpha = 0.2;

image_angle = 90 + point_direction(nodes[(nodecount * 4) - 8], nodes[(nodecount * 4) - 7], nodes[(nodecount * 4) - 4], nodes[(nodecount * 4) - 3]);

if (was_hit > 0 && !global.pause_plat) {
	was_hit += 2;
	force_angle += 15;
	nodelength += 0.05;
	var anim = instance_create(random_range(bbox_left, bbox_right), random_range(bbox_top, bbox_bottom), obj_animation);

	with (anim) {
		sprite_index = spr_bellsparkle;
		image_speed = 0.5;
		image_alpha = other.image_alpha * 2;
	}

	image_alpha -= 0.01;

	if (image_alpha <= 0)
		instance_destroy();

	add_force(lengthdir_x(5 + (was_hit * 0.1), force_angle), lengthdir_y(5 + (was_hit * 0.1), force_angle));
}
