if (wearing_hat == 1) {
	var krloc = [-2, -16];
	var suloc = [4, -16];
	var _kris = 1198;
	var _susie = susie;

	if (round(_susie.image_index) == 1 || round(_susie.image_index) == 3)
		suloc[1] += 2;

	if (round(_kris.image_index) == 1 || round(_kris.image_index) == 3)
		krloc[1] += 2;

	with (obj_actor) {
		if (name == "kris")
			_kris = id;

		if (name == "susie")
			_susie = id;
	}

	if (!i_ex(suhat))
		suhat = scr_marker_ext(susie.x, susie.y, spr_ralsei_hat, 2, 2, undefined, undefined, undefined, susie.depth - 1);

	if (!i_ex(krhat)) {
		snd_play(snd_item);
		krhat = scr_marker_ext(kris.x, kris.y, spr_ralsei_hat, 2, 2, undefined, undefined, undefined, kris.depth - 1);
	}

	setxy(_susie.x + suloc[0], _susie.y + suloc[1], suhat);
	setxy(_kris.x + krloc[0], _kris.y + krloc[1], krhat);
	suhat.depth = _susie.depth - 1;
	krhat.depth = _kris.depth - 1;
}
