if (cutscenecon >= 1 && cutscenecon <= 6) {
	with (obj_mainchara) {
		drawbattlemode = 0;
		battleheart.image_alpha = 0;
		battlealpha = 0;
		battlemode = 0;
		cutscene = 1;
	}
}

with (obj_darkcontroller) {
	if (charcon == 1 && instance_exists(obj_writer))
		charcon = 0;
}
