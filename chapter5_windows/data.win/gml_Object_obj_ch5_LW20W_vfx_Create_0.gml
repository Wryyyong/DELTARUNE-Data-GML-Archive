ominousfademarker1 = scr_marker(0, 0, spr_vfx_ominousFade);
ominousfademarker1.image_alpha = 0;
ominousfademarker2 = scr_marker(0, 0, spr_vfx_ominousFade);
ominousfademarker2.image_alpha = 0;
ominousfademarker3 = scr_marker(0, 0, spr_vfx_ominousFade);
ominousfademarker3.image_alpha = 0;
ominousfademarker1.depth = 4900;
ominousfademarker2.depth = 4900;
ominousfademarker3.depth = 4900;
fademarksin = 0;
fadesinamt = 1;
idealfadesinamt = 1;
fadecon = 0;

fade_in = function() {
	fadecon = 1;
	ominousfademarker1.x = camerax() + 160;
	ominousfademarker1.y = cameray() + 80;
	ominousfademarker2.x = camerax() + 160;
	ominousfademarker2.y = cameray() + 80;
	ominousfademarker3.x = camerax() + 160;
	ominousfademarker3.y = cameray() + 80;
	ominousfademarker1.image_angle = 0;
	ominousfademarker2.image_angle = 0;
	ominousfademarker3.image_angle = 0;
	scr_lerpvar_instance(ominousfademarker1, "image_alpha", 0, 1, 300);
	scr_lerpvar_instance(ominousfademarker2, "image_alpha", 0, 1, 360);
	scr_lerpvar_instance(ominousfademarker3, "image_alpha", 0, 1, 420);
};

fade_out = function() {
	scr_lerpvar_instance(ominousfademarker1, "image_alpha", 1, 0, 120);
	scr_lerpvar_instance(ominousfademarker2, "image_alpha", 1, 0, 180);
	scr_lerpvar_instance(ominousfademarker3, "image_alpha", 1, 0, 240);
	scr_delay_var("fadecon", 2, 240);
};

hide = function() {
	fadecon = 0;
	fademarksin = 0;
	ominousfademarker1.image_alpha = 0;
	ominousfademarker2.image_alpha = 0;
	ominousfademarker3.image_alpha = 0;
};
