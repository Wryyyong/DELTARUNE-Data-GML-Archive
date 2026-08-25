targets = [stringsetloc("No ACT", "obj_plat_foreground_writer_slash_Create_0_gml_4_0"), stringsetloc("Check", "obj_plat_foreground_writer_slash_Create_0_gml_5_0"), stringsetloc("S-Action", "obj_plat_foreground_writer_slash_Create_0_gml_6_0"), stringsetloc("R-Action", "obj_plat_foreground_writer_slash_Create_0_gml_7_0"), stringsetloc("ACT", "obj_plat_foreground_writer_slash_Create_0_gml_8_0"), stringsetloc("DOG-Action", "obj_plat_foreground_writer_slash_Create_0_gml_9_0")];
targets[6] = targets[0];
draw_flowery_act = false;
alphaer = 0;
no_target_text_hasnt = stringsetloc("* No ACTs are available.", "obj_plat_foreground_writer_slash_Create_0_gml_15_0");
no_target_text_susie = stringsetloc("* Susie is recharging.", "obj_plat_foreground_writer_slash_Create_0_gml_16_0");
no_target_text_susie_only = stringsetloc("* Ralsei is recharging. Susie is ready.", "obj_plat_foreground_writer_slash_Create_0_gml_17_0");
no_target_text_ralsei = stringsetloc("* Ralsei is recharging.", "obj_plat_foreground_writer_slash_Create_0_gml_18_0");
no_target_text_ralsei_only = stringsetloc("* Susie is recharging. Ralsei is ready.", "obj_plat_foreground_writer_slash_Create_0_gml_19_0");
no_target_text_both = stringsetloc("* Susie and Ralsei are recharging.", "obj_plat_foreground_writer_slash_Create_0_gml_20_0");
no_target_text_has = stringsetloc("* Press a direction to select an ACT.", "obj_plat_foreground_writer_slash_Create_0_gml_21_0");
blocked_text = stringsetloc("* The enemy is guarding against ACTS!", "obj_plat_foreground_writer_slash_Create_0_gml_22_0");
blocked_text_flowery = stringsetloc("* ACTs blocked by OMEGA!", "obj_plat_foreground_writer_slash_Create_0_gml_23_0");
cols = [8421504, 8421504, 16711935, 65280, 16776960, 65280, 8421504];
xoffset = 0;
yoffset = 0;
side = 1;
evade = false;
writer = -4;
last_target = -4;
last_typer = -4;
last_msg0 = -4;
last_fc = -4;
last_fe = -4;
last_msc = -4;

remember_text_info = function() {
	if (last_typer == -4 && instance_exists(obj_dialoguer_plat)) {
		last_msg0 = global.msg[0];
		last_typer = global.typer;
		last_fc = global.fc;
		last_fe = global.fe;
		last_msc = global.msc;
	}
};

restore_text_info = function() {
	if (last_typer != -4) {
		global.msg[0] = last_msg0;
		global.typer = last_typer;
		global.fc = last_fc;
		global.fe = last_fe;
		global.msc = last_msc;
		last_typer = -4;
	}
};
