for (var i = -1; i < 2; i += 2) {
	with (instance_create(x, y, obj_marker)) {
		sprite_index = other.sprite_index;
		hspeed = 4 * i;
		vspeed = -4;
		gravity = 0.5;
		depth = other.depth;
		scr_doom(self, 16);
	}
}
