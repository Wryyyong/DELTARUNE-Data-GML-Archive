active = false;

with (obj_wateringcan) {
	if (held && can_switch_to_susie) {
		other.active = true;
		other.mode = 2 + mode;
	}
}

with (obj_plat_player) {
	if (show_tutorial) {
		other.active = true;
		other.mode = 3 + show_tutorial;
	}
}

with (obj_climb_kris) {
	if (show_tutorial) {
		other.active = true;
		other.mode = 8;
	}
}

if (i_ex(obj_dw_church_organ)) {
	active = false;

	with (obj_dw_church_organ) {
		if (engaged)
			other.active = true;
	}
}

if (instance_exists(obj_dw_castle_church_climb)) {
	active = false;

	if (obj_dw_castle_church_climb.climbingcon == 1)
		active = true;

	if (scr_trigcheck_ext("nohud", 1164))
		active = false;
}

if (instance_exists(obj_shadowplatform_interactable)) {
	mode = 4;
	active = false;

	with (obj_shadowplatform_interactable) {
		if (con == 1)
			other.active = true;
	}
}
