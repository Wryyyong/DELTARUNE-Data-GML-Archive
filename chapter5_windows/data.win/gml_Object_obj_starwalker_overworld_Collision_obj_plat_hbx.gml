if (visible == 0)
	exit;

visible = 0;
beatcon = 1;
beattimer = 0;
dead = instance_create(x - 92, y - 74, obj_starwalker_battle);
dead.spawnmessage = true;

with (dead) {
	walkcon = 1;
	walktimer = 0;
}

with (shadow)
	instance_destroy();
