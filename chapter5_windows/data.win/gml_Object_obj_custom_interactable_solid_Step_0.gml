if (myinteract == 3) {
	if (i_ex(mydialoguer) == false) {
		global.interact = 0;
		myinteract = 0;

		with (obj_mainchara)
			onebuffer = 5;
	}
}

if (cutscenecon == 1 && !i_ex(obj_cutscene_master))
	cutscene_end();
