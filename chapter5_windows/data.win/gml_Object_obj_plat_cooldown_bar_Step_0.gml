if (global.pause_plat)
	exit;

cooldown_timer--;

if (instance_exists(obj_cutscene_master)) {
	image_alpha -= 0.1;

	if (image_alpha <= 0) {
		cooldown_timer = 0;
		exit;
	}
}

if (cooldown_timer <= 0) {
	if (instance_exists(target))
		target.act_busy = false;

	instance_destroy();
}
