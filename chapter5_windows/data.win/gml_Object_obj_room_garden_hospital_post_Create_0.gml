con = 0;
customcon = 0;
snd_free_all();
_blackall = scr_dark_marker(-10, -10, spr_pixel_white);
_blackall.image_xscale = 999;
_blackall.image_yscale = 999;
_blackall.depth = 5000;
_blackall.image_blend = c_black;
_blackall.image_alpha = 1;
_susie_snore_sfx = -4;
_button_prompt = false;

susie_snore_start = function() {
	_susie_snore_sfx = snd_loop(snd_susie_snore);
};

susie_snore_stop = function() {
	snd_stop(_susie_snore_sfx);
	snd_free(_susie_snore_sfx);
};
