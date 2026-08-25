if (other.name == "ralsei") {
	if (other.followtarget != extflag && other.followtarget != id)
		exit;

	triggered_ra = true;
} else {
	if (other.followtarget != extflag && other.followtarget != id)
		exit;

	triggered_su = true;
}

if (force_jump) {
	with (other)
		force_jump();
}

if (force_axe) {
	with (other)
		force_axe_throw();
}

if (other.name == "susie" && override_axe_throw)
	other.axethrow = enable_axe;

if (force_facing != 0) {
	with (other)
		image_xscale = 2 * other.force_facing;
}
