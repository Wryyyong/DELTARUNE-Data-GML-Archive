if (_music_alt == -4)
	exit;

if (audio_is_playing(_music_alt[1]))
	snd_free(_music_alt[0]);
