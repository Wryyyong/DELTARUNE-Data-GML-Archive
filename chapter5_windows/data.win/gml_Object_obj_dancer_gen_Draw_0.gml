cur_alpha = battlealpha;

if (obj_mainchara.battlemode == 1) {
	if (battlealpha < 0.5)
		battlealpha += 0.04;
} else if (battlealpha > 0) {
	battlealpha -= 0.04;
}
