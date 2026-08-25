if (global.pause_plat)
	scr_pause_alarms();

if (instance_exists(obj_mainchara))
	instance_destroy();
