if (windloop_sound != -4)
	snd_stop(windloop_sound);

event_inherited();
scr_afterimage_color_cleanup();
ds_list_destroy(act_targets_list);

with (foreground_marker)
	instance_destroy();

if (surface_exists(surf))
	surface_free(surf);
