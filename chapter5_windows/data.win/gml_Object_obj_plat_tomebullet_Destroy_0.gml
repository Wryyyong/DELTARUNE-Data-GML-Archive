event_inherited();

if (killed) {
	with (textmarker)
		instance_destroy();

	with (textmarkerback)
		instance_destroy();

	with (instance_create(x - 20, y - 20, obj_animation)) {
		sprite_index = spr_explosion_diagonal;
		snd_play(snd_bomb, 1, 1.3);
		scr_darksize();
		image_speed = 0.5;
	}
} else {
	with (textmarker) {
		scr_lerpvar("hscale", hscale, 3, 12);
		scr_lerpvar("vscale", vscale, 3, 12);
		scr_lerpvar("alpha", 1, 0, 12);
		scr_doom(self, 12);
	}

	with (textmarkerback) {
		scr_lerpvar("hscale", hscale, 3.3, 12);
		scr_lerpvar("vscale", vscale, 3.3, 12);
		scr_lerpvar("alpha", 1, 0, 12);
		scr_doom(self, 12);
	}
}
