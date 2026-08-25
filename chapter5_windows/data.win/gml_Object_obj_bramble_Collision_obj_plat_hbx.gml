hp--;

with (other)
	do_hbx_hit(-4, -other.hitstop);

with (obj_bramble)
	scr_set_platmode_act_active(false);

event_user(10);

if (_act != -4 && instance_exists(_act))
	_act.blocked = true;
