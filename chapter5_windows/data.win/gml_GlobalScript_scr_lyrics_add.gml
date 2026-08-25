function scr_lyrics_add(arg0, arg1, arg2 = "") {
	if (arg2 == "") {
		arg2 = arg1;
		arg1 = string_replace_all(arg1, "-", "");
		arg1 = string_replace_all(arg1, "<", "");
		arg1 = string_replace_all(arg1, ">", "");
		arg1 = string_replace_all(arg1, "＜", "");
		arg1 = string_replace_all(arg1, "＞", "");
		arg1 = string_replace_all(arg1, "+", "");
		arg1 = string_replace_all(arg1, "＋", "");
	}

	lyric_time[lyric_count] = arg0;
	lyrics[lyric_count] = arg1;
	timed_lyrics[lyric_count] = arg2;
	lyric_count++;
}
