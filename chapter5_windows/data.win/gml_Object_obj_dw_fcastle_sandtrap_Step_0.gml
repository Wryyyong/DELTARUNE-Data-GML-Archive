siner++;
scr_populatechars();

if (!init)
	init = 1;

event_user(1);
event_user(2);

if (scarecrowcreatecon == 0) {
	if (scr_trigcheck("scarecrowconincrement")) {
		scarecrowcreatecon = 1;
		makescarecrow();
	}
}

if (scarecrowcreatecon == 1) {
	var doGoOn = false;

	with (shiscare) {
		if (con >= 1)
			doGoOn = true;
	}

	if (doGoOn) {
		makeshihat();
		scarecrowcreatecon = 2;
	}
}
