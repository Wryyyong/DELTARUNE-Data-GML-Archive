if (global.plot >= 590)
	exit;

var recruited_all = scr_recruited_all_previous();

if (!snd_is_playing(global.currentsong[1])) {
	var audio_file = recruited_all ? "castle_funk_long.ogg" : "castletown.ogg";
	var audio_vol = recruited_all ? 0.7 : 1;
	global.currentsong[0] = snd_init(audio_file);
	global.currentsong[1] = mus_loop_ext(global.currentsong[0], audio_vol, 1);
}
