var foxmarker = scr_dark_marker(x, y, spr_tree_fox_idle);

with (foxmarker) {
	scr_depth();
	scr_doom(self, 70);
}

snd_play(snd_creepylaugh);
scr_script_delayed(scr_fadeout, 30, 30);
alarm[10] = 70;
