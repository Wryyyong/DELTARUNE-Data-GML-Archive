if (is_culled)
	exit;

if (leaves != -4 && index > -1) {
	var dist = point_distance(leaves.x, leaves.y, x, y);
	var distx = x - leaves.x;
	var disty = y - leaves.y;
	var ang = 90 + leaves.image_angle;
	var xbias = lengthdir_x(24, ang);
	var ybias = lengthdir_y(24, ang);

	for (var i = 0; i < dist; i += 24) {
		t = i / dist;
		draw_sprite_ext(spr_plat_slashpusher_orb, 0, leaves.x + xbias + (ease_inout_sine(t, 0, 1, 1) * distx), leaves.y + ybias + (ease_inout_sine(t, 0, 1, 1) * disty), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
		xbias *= 0.9;
		ybias *= 0.9;
	}
}

var t = volleys[volley_index][bullet_index];

if (t == 3 && con < 2) {
	var target = -4;

	if (instance_exists(obj_cutscene_master))
		exit;

	var xscale = 1000;
	var xx = x + lengthdir_x(30, image_angle) + lengthdir_y(10, image_angle);
	var yy = (y - lengthdir_x(10, image_angle)) + lengthdir_y(30, image_angle);

	if (target != -4)
		xscale = point_distance(xx, yy, target.x, target.y);

	var alph = clamp(-shottimer / 20, -1, 0) + 0.5 + (0.1 * sin(current_time * 0.01));
	draw_sprite_ext(spr_pxwhite, 0, xx, yy, xscale, 2, image_angle, c_red, alph);
}

event_inherited();
