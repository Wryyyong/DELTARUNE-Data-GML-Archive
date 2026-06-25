if (!instance_exists(target)) {
	instance_destroy();
	exit;
}

depth = 1500;
x = target.x;
y = target.bbox_top - 40;

if (cooldown_timer_max == -1)
	cooldown_timer_max = cooldown_timer;
