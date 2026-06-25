if (render_in_front && instance_exists(obj_platswap)) {
	var extradepth = 0;

	if (obj_platswap.mode == 1)
		extradepth -= 1000000;

	var depth_top = (1200000 - (bbox_top * 10)) + depthbonus + 200000 + extradepth;
	var depth_bot = (1200000 - (bbox_bottom * 10)) + depthbonus + 200000 + extradepth;
	depth = depth_top;
}
