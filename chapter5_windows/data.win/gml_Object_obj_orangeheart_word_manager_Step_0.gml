if (!i_ex(obj_debug_orangeheartcontroller)) {
	instance_destroy();
	exit;
}

timer++;

if (timer >= timer_goal) {
	timer -= timer_goal;

	with (instance_create(x, y, obj_orangeheart_bullet_word)) {
		direction = 270;
		image_angle = direction;
		speed = other.b_speed * other.dir;
		wordtroller = other.id;
	}
}

if (x < (camerax() - 40))
	instance_destroy();
