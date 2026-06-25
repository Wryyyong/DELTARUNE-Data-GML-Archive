plat.x = x - (50 * image_xscale);
plat.y = y;
plat.image_xscale = 2.5 * image_xscale;
scr_plat_set_difference();
depth = startdepth;
var blockeddepth = startdepth + 1000;

if (place_meeting(x, y, obj_plat_player)) {
	depth = max(startdepth, obj_plat_player.depth + 20);
	blockeddepth = depth + 980;
}

depth = lerp(depth, blockeddepth, blockedlerp);
hook.depth = depth - 1;
image_blend = merge_color(original_blend, c_black, blockedlerp * 0.5);
hook.image_blend = image_blend;

if (blockedlerp > 0)
	plat.mask_index = spr_plat_blankmask;
else
	plat.mask_index = -4;
