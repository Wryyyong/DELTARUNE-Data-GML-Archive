if (instance_exists(hook)) {
	hook.active = true;
	hook.x = x;
	hook.y = y;
	hook.newx = x;
	hook.newy = y + (100 * image_yscale);
	hook.image_blend = image_blend;
}
