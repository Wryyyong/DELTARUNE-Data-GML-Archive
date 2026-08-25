t += tt;
wait = max(wait - 1, 0);

if (border_fixate)
	exit;

if (!scaling)
	exit;

if (instance_exists(owner) && !dispersed) {
	x = owner.x + (sin(t * fx) * ax);
	y = owner.y + (cos(t * fy) * ay);
	depth = owner.depth;

	if (instance_exists(obj_plat_player)) {
		if (sign(x == xprevious) == sign(bg_side))
			depth = obj_plat_player.depth + (bg_side * 10);
		else
			depth = obj_plat_player.depth - (bg_side * 10);
	}
}

image_xscale = cos(t * ff) * scale;
image_yscale = sin(t * ff) * scale;
image_angle += rspd;

if (dispersed)
	speed *= 0.95;
