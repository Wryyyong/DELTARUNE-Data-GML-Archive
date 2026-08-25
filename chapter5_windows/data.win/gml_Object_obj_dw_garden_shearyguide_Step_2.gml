if ((cutscenecon >= 1 && cutscenecon <= 6) || shrubcon != 0) {
	with (obj_mainchara) {
		battleheart.image_alpha = 0;
		battlealpha = 0;
		battlemode = 0;

		if (other.shrubcon == 0) {
			drawbattlemode = 0;
			cutscene = 1;
		}
	}
}

with (obj_darkcontroller) {
	if (charcon == 1 && instance_exists(obj_writer))
		charcon = 0;
}
