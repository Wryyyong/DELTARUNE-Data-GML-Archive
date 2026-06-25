var cf = ds_list_find_value(flower_list, 0);
snd_play(snd_bombfall);
scr_script_delayed(snd_play, 2, snd_bombfall);
scr_script_delayed(snd_play, 4, snd_bombfall);

with (cf) {
	stop = true;
	alarm[0] = 2;
}

alarm[0] = attack_speed;
