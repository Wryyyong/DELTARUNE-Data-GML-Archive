if (bg_x < 512)
	bg_x += 512;

if (bg_x > 0)
	bg_x -= 512;

if (visible > 0) {
	image_alpha += 0.05;
	var _herofade = 0.05;

	with (obj_herokris)
		image_alpha -= _herofade;

	with (obj_herosusie)
		image_alpha -= _herofade;

	with (obj_heroralsei)
		image_alpha -= _herofade;
}
