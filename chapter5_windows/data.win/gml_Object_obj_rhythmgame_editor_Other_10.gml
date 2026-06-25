if (bpm_count > 1 || signature_count > 1) {
	scr_rhythmgame_editor_info_save(infostring + ".txt");
	scr_rhythmgame_editor_info_save(infostring + "_export.txt", true);
}

scr_rhythmgame_editor_save(savestring + ".txt");
scr_rhythmgame_editor_save(savestring + "_export.txt", true);

if (song_id == 12 || (song_id == 14 && instrument == 2))
	scr_rhythmgame_editor_save_simple(savestring + "_simple.txt");
