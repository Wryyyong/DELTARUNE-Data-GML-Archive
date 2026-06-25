if (!init) {
	init = 1;

	if (i_ex(obj_mainchara) && obj_mainchara.y < 400)
		scr_fadein(60);

	with (obj_plat_pinatabell)
		on_hit = other.right_bell_hit;
}
