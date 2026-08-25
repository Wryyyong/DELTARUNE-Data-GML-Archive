layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
hasgun = global.flag[1454] < 9;
bluestring = -4;
bounce_items = [];

make_bounceflowers = function() {
	for (var i = 0; i < array_length(bounce_items); i++)
		bounce_items[i].visible = 1;
};

pattern_ran_out = false;
kaw_con = 0;
npc_kawkaw = -4;

if (global.flag[1454] >= 100) {
	var pet_kawkaw = function() {
		kaw_con = 1;
		global.interact = 1;

		with (npc_kawkaw)
			scr_destroy_platmode_act();
	};

	npc_kawkaw = scr_plat_makeactor_fromasset(findspriteinfo(spr_kakaw_idle, "NPCs"));

	with (npc_kawkaw) {
		turn(false);
		init = 0;
		scr_configure_platmode_act(pet_kawkaw, "all", stringsetloc("Pet", "obj_dw_fcastle_yellow_miniboss_slash_Create_0_gml_35_0"), stringsetloc("Pet the cute.", "obj_dw_fcastle_yellow_miniboss_slash_Create_0_gml_36_0"));
	}
}

bullet_pattern_expired_string = stringsetsubloc("* BULLET PATTERN ran out of energy!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_yellow_miniboss_slash_Create_0_gml_43_0");

pattern_expire = function() {
	pattern_ran_out = true;

	if (!instance_exists(obj_plat_barrier)) {
		scr_speaker("no_name");
		msgset(0, bullet_pattern_expired_string);
		d_make_plat(false, 4, undefined, undefined, true);
	}
};
