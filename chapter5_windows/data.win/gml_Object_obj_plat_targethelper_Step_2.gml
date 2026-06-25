if (!instance_exists(owner)) {
	instance_destroy();
	exit;
}

depth = 1490 - (5 * hoverlerp);

if (!active)
	depth += 1;

if (active && !blocked)
	activetimer++;
else
	activetimer = 0;

x = owner.x;
y = owner.y;
sprite_index = owner.sprite_index;
image_index = owner.image_index;
image_xscale = owner.image_xscale;
image_yscale = owner.image_yscale;
image_angle = owner.image_angle;

if (!blocked && active && instance_exists(obj_plat_player) && obj_plat_player.targetmode) {
	image_blend = owner.image_blend;
	image_alpha = owner.image_alpha;
} else {
	if (newx != -1)
		cx = newx;
	else
		cx = mean(owner.bbox_left, owner.bbox_right);

	if (newy != -1)
		cy = newy;
	else
		cy = mean(owner.bbox_top, owner.bbox_bottom);
}
