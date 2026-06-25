function scr_plat_create_stunspark() {
	var spark = instance_create(random_range(bbox_left, bbox_right), random_range(bbox_top, bbox_bottom), obj_marker);

	with (spark) {
		sprite_index = spr_plat_rudebuster_sparks;
		image_speed = 0;
		depth = other.depth - 1;
		image_index = irandom_range(0, 3);
		image_angle = random_range(0, 360);
		scr_shakeobj();
		scr_doom(self, 2);
	}
}
