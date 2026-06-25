timer++;

if (timer == 60)
	instance_destroy();

if (global.turntimer < 1)
	instance_destroy();
