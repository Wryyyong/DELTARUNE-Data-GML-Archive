var delete_self = true;

if (instance_exists(obj_dialoguer)) {
	depth = obj_dialoguer.depth - 1;
	delete_self = false;
}

if (instance_exists(obj_dialoguer_plat)) {
	depth = obj_dialoguer_plat.depth - 1;
	delete_self = false;
}

if (global.pause_plat)
	exit;

if (can_exist_by_itself)
	delete_self = false;

if (i_ex(obj_dialoguer) || i_ex(obj_dialoguer_plat))
	blendlerp = scr_approach(blendlerp, 1, 0.1);
else
	blendlerp = scr_approach(blendlerp, 0, 0.1);

colblend = merge_color(c_orange, c_black, 0.5 * blendlerp);
lifetime--;

if (lifetime <= 0)
	delete_self = true;

if (delete_self)
	instance_destroy(self);
