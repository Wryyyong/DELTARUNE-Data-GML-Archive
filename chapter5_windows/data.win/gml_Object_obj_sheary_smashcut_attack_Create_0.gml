timer = 10;
timer2 = 12;
side = -1;
aim_counter = 0;
type = 1;
sideprevious = -2;
target = 4;
damage = 92;
difficulty = 0;

if (!i_ex(obj_sheary_smashcut_manager)) {
	instance_create(0, 0, obj_sheary_smashcut_manager);
	snd_volume(snd_rumble, 0.5, 0);
	snd_loop(snd_rumble);
}
