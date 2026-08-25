target = 4;
damage = 100;

if (i_ex(obj_pink_enemy))
	damage = obj_pink_enemy.damage;

ammo = 5;
pattern_repeat = 0;
difficulty = 0;
closed = 2;
surface_effect = surface_create(640, 480);
l_patterns = ds_list_create();
l_timings = ds_list_create();
l_audience_y = ds_list_create();
l_audience_sway = ds_list_create();
l_audience_angle = ds_list_create();
l_audience_showup = ds_list_create();
l_audience_hater = ds_list_create();
l_audience_shoottime = ds_list_create();
audience_number = 28;
audience_hitbox[audience_number] = -4;
audience_popout = 0;
hater_popout = 0;
var i = 0;

repeat (audience_number) {
	ds_list_add(l_audience_y, random(60) + choose(0, 180));
	ds_list_add(l_audience_sway, 3 + random(9));
	ds_list_add(l_audience_angle, random(360));
	audience_hitbox[i] = -4;
	i++;
}

i = 14;

repeat (14) {
	i--;
	curtain_sway[i] = 0;
	curtain_angle[i] = 0;
}

speaker_scale[1] = 1;
speaker_scale[0] = 1;
speaker_cycle = 0;
speaker_phase = 0;
phase = 0;
pattern_time = 0;
