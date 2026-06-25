if (walking && collision_rectangle(x + 6, y + 60, (x - 6) + sprite_width, (y - 12) + sprite_height, obj_mainchara, false, true)) {
	event_user(0);

	with (obj_foxstamp) {
		scr_lerpvar("image_alpha", image_alpha, 0, 5);
		scr_doom(self, 5);
	}
}
