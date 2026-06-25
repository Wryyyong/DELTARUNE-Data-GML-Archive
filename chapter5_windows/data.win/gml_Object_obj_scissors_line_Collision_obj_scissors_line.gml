if (abs(count - other.count) < 3)
	exit;

if (count >= 4 || other.count >= 4) {
	with (obj_scissors_act_controller)
		acttimer = acttimermax;
}
