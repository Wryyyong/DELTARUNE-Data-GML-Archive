if (!strength_tester_countdown)
	exit;

if (!noelle_countdown_start) {
	noelle_countdown_start = true;

	with (noelle_countdown)
		show_speech();
}

snd_play(snd_txtnoe);
countdown_char_count++;

if (countdown_char_count < countdown_char_max) {
	alarm[0] = 1;
} else if (countdown_char_index < (array_length(countdown_chars) - 1)) {
	countdown_char_count = 0;
	countdown_char_index++;
	countdown_char_max = countdown_chars[countdown_char_index];
	alarm[0] = 45;
	noelle_countdown_start = false;
} else {
	strength_tester_countdown_finish = true;
}
