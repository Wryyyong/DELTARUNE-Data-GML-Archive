direction += (spin * 3 * (3.14 * (life_time / max(1, life_time_max))));
life_time++;

if (life_time >= life_time_max)
	instance_destroy();
