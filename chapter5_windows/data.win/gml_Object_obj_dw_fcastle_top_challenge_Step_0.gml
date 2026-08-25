if (!init)
	init = true;

if (global.pause_plat)
	exit;

if (con == 0 && scr_trigcheck_ext("warn", 910)) {
	scr_speaker("ralsei");
	msgsetsubloc(0, "\\E9* This way doesn't lead to the Fountain...", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_top_challenge_slash_Step_0_gml_20_0");
	d_make_plat(0, 1);
	con = 1;
	scr_flag_set_ext(PROGRESS_FLAG, _WARN_BIT, 1);
}
