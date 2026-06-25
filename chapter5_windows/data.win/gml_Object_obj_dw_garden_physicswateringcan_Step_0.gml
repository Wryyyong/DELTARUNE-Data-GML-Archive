if (state == 0) {
	fakeyspeed += fakegrav;
	fakeheight += fakeyspeed;
	image_angle += rotation_speed;
	rotation_speed *= 0.99;
	scr_depth(self, -fakeheight);

	if (fakeheight >= 0) {
		bounces++;
		hspeed *= (0.5 + (sign(rotation_speed) * 0.5));
		vspeed *= 0.5;
		rotation_speed *= choose(0.7, 1.3, -0.7, -1.3);
		snd_play(snd_bombfall);
		fakeyspeed *= -0.5;
		fakeheight = 0;
		vspeed = 0;
		hspeed = 0;
		state = 1;
	}
} else {
	hspeed = 0;
	vspeed = 0;
	fakeheight = 0;
	gravity = 0;
}
