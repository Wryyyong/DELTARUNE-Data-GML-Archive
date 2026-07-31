if (state == 0) {
	fakeyspeed += fakegrav;
	fakeheight += fakeyspeed;
	image_angle += rotation_speed;
	rotation_speed *= 0.99;
	scr_depth(self, -fakeheight - 8);

	if (fakeheight >= 0) {
		bounces++;
		hspeed *= (0.5 + (sign(rotation_speed) * 0.5));
		vspeed *= 0.5;
		rotation_speed *= choose(0.7, 1.3, -0.7, -1.3);
		obj_concurrent_sound_manager.this_frame_sound = 405;
		fakeyspeed *= -0.5;
		fakeheight = 0;
		vspeed = 0;
		hspeed = 0;
		state = 1;
		image_angle = round(image_angle / 45) * 45;

		if (destroy_on_overlap && place_meeting(x, y, obj_solidblock)) {
			with (instance_create(x, y, obj_animation)) {
				sprite_index = spr_dustcloud;
				image_xscale = 2;
				image_yscale = 2;
			}

			instance_destroy();
		}
	}
} else {
	hspeed = 0;
	vspeed = 0;
	fakeheight = 0;
	gravity = 0;
}
