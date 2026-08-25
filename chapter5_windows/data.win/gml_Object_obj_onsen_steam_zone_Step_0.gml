timer++;

if (timer >= threshold) {
	timer = 0;

	with (scr_marker_fancy(random_range(bbox_left, bbox_right), random_range(bbox_bottom, bbox_top), 6995)) {
		scr_size(2, 2);
		image_speed = 1;
		depth = 100000;
		scr_doom(self, 25);
	}
}
