alarm[10] = 6;

if (platformmode == 0) {
	cs = instance_create(bread.x + random(120), bread.y + 26 + random(24), obj_marker);

	with (cs) {
		sprite_index = spr_shine;
		scr_darksize();
		vspeed = -4;
		scr_lerpvar("image_alpha", 1, 0, 30);
		scr_doom(self, 30);
	}

	cs.depth = bread.marker.depth - 1;
}
