snd_play_x(snd_explosion_firework, 0.8, 1);

for (i = 0; i < ds_list_size(triangles); i++) {
	with (ds_list_find_value(triangles, i)) {
		direction = image_angle;
		speed = (offset / 3.6) - 1;
		destroyonhit = true;
		grazed = false;
		active = true;
		image_blend = make_color_rgb(255, 242, 25);
	}
}

instance_destroy();
