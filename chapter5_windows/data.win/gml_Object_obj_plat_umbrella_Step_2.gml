event_inherited();
depth = startdepth;
var blockeddepth = startdepth + 1000;

if (place_meeting(x, y, obj_plat_player)) {
	depth = max(startdepth, obj_plat_player.depth + 20);
	blockeddepth = depth + 980;
}

depth = lerp(depth, blockeddepth, is_background * 0.75);
image_blend = merge_color(c_white, c_black, is_background * 0.75);

if (instance_exists(hook)) {
	hook.depth = depth - 1;
	hook.image_blend = image_blend;
}
