if (visible) {
	cs = instance_create(x + random(120), y + 26 + random(24), obj_marker);

	with (cs) {
		sprite_index = spr_shine;
		scr_darksize();
		vspeed = -4;
		scr_lerpvar("image_alpha", 1, 0, 30);
		scr_doom(self, 30);
	}

	cs.depth = depth - 1;
}

alarm[10] = 6;
