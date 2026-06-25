if (instance_exists(hook)) {
	hook.active = true;
	hook.x = x + (0.5 * sprite_width);
	hook.y = y + hook_y_offset;
	hook.newx = x + (0.5 * sprite_width);
	hook.newy = y + hook_y_offset;
	var d = depth;

	with (obj_plat_fusuma_mask) {
		if (!far_background) {
			d = depth;
			break;
		}
	}

	hook.depth = d - 1;
	hook.image_index = 0;

	if (position_lerp == 1 && perma_hook_flag >= 0)
		hook.image_index = 1;

	hook.image_index += 2 * fusuma_frame;
}
