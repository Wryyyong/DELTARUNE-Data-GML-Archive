scr_bullet_init();

if (i_ex(obj_trashy_trio))
	scr_bullet_inherit_from(id, 960);

image_angle = 180;
size = 5;
length = 240;
beam_on = false;
active = false;
destroyonhit = false;

trashy_beam_go = function() {
	if (beam_on) {
		length = 240;
		scr_lerpvar("size", 64, 0, 16, 4, "out");
		active = false;
		beam_on = false;
	} else {
		size = 80;
		scr_lerpvar("size", 120, 64, 4);
		length = 0;
		scr_lerpvar("length", 0, 240, 2);
		snd_play(snd_scytheburst, 1, 0.5);
		scr_shakescreen(10);
		scr_var_delay("active", true, 4);
		scr_script_delayed(function() {
			trashy_beam_go();
		}, 60);
		beam_on = true;
	}
};
