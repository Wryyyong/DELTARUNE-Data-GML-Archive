var play_song = true;
var song_file = "town.ogg";
var pitch = 1;

if (global.plot < 105) {
	song_file = "mus_birdnoise.ogg";
} else if (global.plot < 190) {
	play_song = true;
	song_file = "festival.ogg";
} else {
	play_song = false;
}

if (play_song) {
	if (!snd_is_playing(global.currentsong[1])) {
		global.currentsong[0] = snd_init(song_file);
		global.currentsong[1] = mus_loop_ext(global.currentsong[0], 1, pitch);
	}
}
