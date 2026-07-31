layer_set_visible("NPCs", 0);
con = 0;
timer = 0;
init = 0;
treasure = -4;
roomstateflag = 1309;
walkerflag = 254;

chest_bounce = function() {
	con = 1;
	var sw = 1364;

	if (instance_exists(sw)) {
		with (instance_create(sw.x - 20, sw.y + 12, obj_marker)) {
			var gm = scr_genmarker("treasure");
			sprite_index = spr_treasurebox_pink;
			scr_darksize();
			image_speed = 0;
			scr_depth();
			scr_lerpvar("x", x, gm.x, 18);
			scr_lerpvar("y", y, gm.y, 18, 1, "in");
		}
	}
};

make_chest = function() {
	var gm = scr_genmarker("treasure");
	instance_create(gm.x, gm.y, obj_treasure_room).sprite_index = spr_treasurebox_pink;
};

starwalker_defeated = function() {
	con = 1;
	timer = 0;
	global.flag[roomstateflag] = 1;
};

starwalker_gone = function() {
	con = 2;
	timer = 0;
	global.interact = 0;

	with (obj_starwalker_battle)
		instance_destroy();

	with (obj_starwalker_overworld)
		instance_destroy();

	make_tropical_starwalker();
};

npc_tropical = -4;

make_tropical_starwalker = function() {
	npc_tropical = scr_makenpc_fromasset(findsprite(spr_npc_tropicalstarwalker));
	scr_setnpclogic(npc_tropical, {
		animspeed: 0
	}, function(arg0) {
		scr_speaker("no_name");
		msgsetloc(0, "* These \\cZtropical birds\\cW &are \\cZTropissing\\cW&     me off/", "obj_dw_garden_starwalkerdash_slash_Create_0_gml_53_0");
		msgnextloc("* I am the&\\cZTropical    starwalker\\cW/%", "obj_dw_garden_starwalkerdash_slash_Create_0_gml_54_0");
	});
};
