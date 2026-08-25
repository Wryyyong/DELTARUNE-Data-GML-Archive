if (flower_rotate_speed > 0) {
	flower.image_angle += flower_rotate_speed;
	flower_rotate_speed -= 0.8;

	if (flower_rotate_speed <= 0)
		flower_rotate_speed = 0;
}
