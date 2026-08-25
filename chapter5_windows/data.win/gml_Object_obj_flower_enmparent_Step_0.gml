event_inherited();

if (global.pause_plat)
	exit;

if (hit > 0)
	hit--;

if (shake > 0)
	shake--;

if (parallax_depth > 0 && instance_exists(su_act))
	su_act.blocked = true;

if (!_hp_init) {
	_hp_init = true;
	__max_hp = hp;
}

if (update_depth)
	scr_plat_depthcast();

if (is_stunned) {
	stun_timer++;
	su_act.blocked = true;
	shake = 5;

	if ((stun_timer % 2) == 1)
		scr_plat_create_stunspark();

	if (stun_timer >= stun_duration) {
		is_stunned = false;
		stun_timer = 0;
		shake = 0;
		su_act.blocked = su_act_blocked_pre_stun;
		on_stun_recover();
	}
}
