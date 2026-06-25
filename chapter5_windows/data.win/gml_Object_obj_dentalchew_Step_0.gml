if (action == 0 && point_distance(x, y, xstart, ystart) > end_point) {
	action = 1;
	speed = 0;
	snd_stop(sfx);
}

if (action == 2)
	image_angle += (speed * 10);
