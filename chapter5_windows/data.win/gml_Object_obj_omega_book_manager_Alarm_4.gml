if (instance_number(obj_omega_book_word) > 3) {
	alarm[4] = 1;
	exit;
}

alarm[4] = 55 + random(55);
var picker = side_bias();

if (picker == 1)
	picker = choose(0, 2);

if (picker == 2) {
	with (scr_bullet_create(obj_growtangle.x + (125 * dsin(angle)) + (-80 * dcos(angle)), (obj_growtangle.y + (125 * dcos(angle))) - (-80 * dsin(angle)), obj_omega_book_word)) {
		side = 1;
		xoff = 125;
		yoff = -80;
		left = 0;
		right = 20;
		scr_lerpvar("right", 20, 100, 20);
		scr_script_delayed(scr_lerpvar, 50, "left", 0, 80, 15);
		scr_script_delayed(scr_lerpvar, 50, "zoff", 0, 80, 15);
	}
} else {
	with (scr_bullet_create((obj_growtangle.x - (125 * dsin(angle))) + (-80 * dcos(angle)), obj_growtangle.y - (125 * dcos(angle)) - (-80 * dsin(angle)), obj_omega_book_word)) {
		side = 0;
		xoff = -125;
		yoff = -80;
		left = 80;
		right = 100;
		zoff = 80;
		scr_lerpvar("left", 80, 0, 20);
		scr_lerpvar("zoff", 80, 0, 20);
		scr_script_delayed(scr_lerpvar, 50, "right", 100, 20, 15);
	}
}
