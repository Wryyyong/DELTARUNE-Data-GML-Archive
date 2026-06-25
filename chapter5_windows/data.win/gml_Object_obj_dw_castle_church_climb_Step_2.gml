if (catchinteract) {
	global.interact = 1;
	global.charcon = 0;

	with (obj_darkcontroller) {
		global.menuno = -1;
		charcon = 0;
		deschaver = 0;

		with (obj_mainchara) {
			threebuffer = 2;
			twobuffer = 2;
		}
	}
}
