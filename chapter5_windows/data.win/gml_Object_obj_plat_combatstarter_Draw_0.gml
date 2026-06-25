if (con == 0) {
	var oldy = y;
	y += (sin(wingtimer / 12) * 6);
	var cols = array_length(colors);
	shader_replace_simple_set_hook(38);

	for (var i = 0; i < 16; i++) {
		var imod = (i % 2) - 0.5;
		var col = colors[i % cols];
		var xx = sin(((animtimer * (1 + (0.02 * i)) * ((1 * imod) + (imod * 0.00312))) + (i * 3)) * 0.15) * (14 + (14 * ((i * 1.35) % 6)));
		var yy = cos(((animtimer * (1 - (0.02 * i)) * ((1 * imod) + (imod * 0.0113))) + (i * i * 2)) * 0.2) * (14 + (14 * ((i * 1.65) % 6)));
		draw_sprite_ext(spr_flowerfx_colorless, 0, x + xx, y + yy, 1, 1, (i * 60) + (animtimer * i), col, image_alpha);
	}

	shader_replace_simple_reset_hook();
	y = oldy;
}
