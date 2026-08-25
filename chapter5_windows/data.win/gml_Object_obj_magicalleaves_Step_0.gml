if (place_meeting(x, y, obj_mainchara) || place_meeting(x, y, obj_caterpillarchara))
	image_alpha = lerp(image_alpha, 1, 0.125);
else
	image_alpha = lerp(image_alpha, 0, 0.125);
