if (_parent == -4)
	exit;

if (!_is_active)
	exit;

if (i_ex(obj_writer)) {
	with (obj_writer) {
		skippable = 0;
		rate = 3;
		preventcskip = true;
	}

	if (obj_writer.reachedend == 1) {
		if (button1_p() || button2_h() || button3_p()) {
			with (obj_writer)
				forcebutton1 = 1;
		}
	}
} else {
	hide();
}
