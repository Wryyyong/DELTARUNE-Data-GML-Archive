if (save_kris_hp == global.hp[1] && save_susie_hp == global.hp[2] && save_kralsei_hp == global.hp[3] && type == 146)
	global.flag[1870] = 1;

if (type == 630 && i_ex(obj_flowery_enemy)) {
	if (obj_flowery_enemy.did_sethaqua_attack_hit_count < 3)
		obj_flowery_enemy.did_sethaqua_attack_without_getting_hurt = true;

	obj_flowery_enemy.did_sethaqua_attack_hit_count = 0;
}
