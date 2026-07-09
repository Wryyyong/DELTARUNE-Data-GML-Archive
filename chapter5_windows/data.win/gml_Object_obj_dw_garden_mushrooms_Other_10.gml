function endConvo() {
	k_d();
	global.interact = 0;
	myinteract = 0;
}

var mushrooms = [findsprite(spr_facade_diner_register, "NPCs"), findsprite(spr_facade_diner_stool, "NPCs", c_yellow), findsprite(spr_facade_diner_stool, "NPCs", c_fuchsia), findsprite(spr_facade_diner_stool, "NPCs", c_lime), findsprite(spr_facade_diner_stool, "NPCs", c_red)];

for (var i = 0; i < array_length(mushrooms); i++) {
	mushnpcs[i] = scr_makenpc_fromasset(mushrooms[i]);
	mushnpcs[i].issolid = true;
	mushnpcs[i].marker.image_blend = c_white;
	scr_setnpclogic(mushnpcs[i], {}, scr_mushroomstack_biteprompt, scr_mushroomstack_biteresolution);
}

npc_rock = scr_makenpc_fromasset(findsprite(spr_rock3d));
npc_rock.issolid = false;
npc_rock.collision_lenient = true;
scr_setnpclogic(npc_rock, {}, function(arg0) {
	scr_speaker("no_name");
	msgsetloc(0, "* (A fluffy rock^1. It lacks the swag to press down a switch.)/%", "obj_dw_garden_mushrooms_slash_Other_10_gml_32_0");
});
instance_create(npc_rock.x, npc_rock.y, obj_dw_garden_secretfox).assign_target(npc_rock);
npc_special_shroom = scr_makenpc_fromasset(findsprite(spr_facade_diner_stool, "NPCs", c_aqua));
npc_special_shroom.issolid = false;
npc_special_shroom.collision_lenient = true;
npc_special_shroom.marker.image_blend = c_white;

with (instance_create(npc_special_shroom.x, npc_special_shroom.y, obj_dw_garden_secretfox)) {
	assign_target(other.npc_special_shroom);
	manual_check = true;
	watering_cans = true;
}

npc_bush = scr_makenpc_fromasset(findsprite(spr_enemy_floradin_bush));
npc_bush.issolid = false;
npc_bush.collision_lenient = true;
scr_setnpclogic(npc_bush, {
	animspeed: 0
}, function(arg0) {
	scr_speaker("no_name");
	msgsetloc(0, "* (A bush with a bushy tail.)/%", "obj_dw_garden_mushrooms_slash_Other_10_gml_50_0");
});
instance_create(npc_bush.x, npc_bush.y, obj_dw_garden_secretfox).assign_target(npc_bush);
npc_sign = scr_makenpc_fromasset(findsprite(spr_npc_sign, "NPCs", c_blue));
npc_sign.marker.image_blend = c_white;
npc_sign.collision_lenient = true;
npc_sign.issolid = false;
instance_create(npc_sign.x, npc_sign.y, obj_dw_garden_secretfox).assign_target(npc_sign);
scr_setnpclogic(npc_sign, {}, function(arg0) {
	scr_speaker("no_name");
	msgsetloc(0, "* (You pet the sign.)/", "obj_dw_garden_mushrooms_slash_Other_10_gml_61_0");
	msgnextloc("* (It's fuzzy.)/%", "obj_dw_garden_mushrooms_slash_Other_10_gml_62_0");
});
npc_floradinn = scr_makenpc_fromasset(findsprite(spr_enemy_floradin));
npc_floradinn.issolid = false;
npc_floradinn.watered = false;

npc_floradinn.can_water = function() {
	return !npc_floradinn.watered;
};

npc_floradinn.draw_watering_reticle = function() {
	with (obj_dw_garden_mushrooms.npc_floradinn.marker)
		scr_draw_outline(2, 16776960, 1);
};

npc_cutscene_sign = scr_makenpc_fromasset(findsprite(spr_npc_sign, "NPCs", c_red));
npc_cutscene_sign.marker.image_blend = c_white;
scr_setnpclogic(npc_cutscene_sign, {}, function(arg0) {
	if (global.flag[1319] == 2 || global.plot >= 280) {
		scr_speaker("no_name");
		msgsetloc(0, "* (The theaters sold out^1. No more theaters for sale.)/%", "obj_dw_garden_mushrooms_slash_Other_10_gml_75_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* (The theaters sold out.)/%", "obj_dw_garden_mushrooms_slash_Other_10_gml_78_0");
		scr_flag_set(1319, scr_flag_get(1319) + 1);
		scr_flag_set(7, 1);

		with (obj_dw_garden_mushrooms)
			cutscenecon = 1;
	}
});
scr_setnpclogic(npc_floradinn, {}, function(arg0) {
	if (npc_floradinn.watered) {
		scr_speaker("no_name");
		msgsetloc(0, "* Gross^1, you wetted my giant tail^1. Now I need to swisch it around to dry it./", "obj_dw_garden_mushrooms_slash_Other_10_gml_90_0");
		msgnextloc("* W-woah!!^1! (destroys buildings because it's so big)\nYOU GUYS!!!/%", "obj_dw_garden_mushrooms_slash_Other_10_gml_91_0");
	} else if (global.flag[1362] > 0) {
		scr_speaker("no_name");
		msgsetloc(0, "* I was supposed to guard here^1. But I think someone was impersonating me./", "obj_dw_garden_mushrooms_slash_Other_10_gml_95_0");
		msgnextloc("* \\M1Impersonating me and my big fluffy $$$$-ing tail.../%", "obj_dw_garden_mushrooms_slash_Other_10_gml_96_0");
	} else {
		var shroomstacksize = 0;

		with (obj_dw_garden_shroomstack) {
			if (mytarget == "kris")
				shroomstacksize = array_length(stack);
		}

		if (shroomstacksize > 0) {
			snd_play(snd_item);

			with (obj_dw_garden_shroomstack)
				stack = [];

			if (obj_dw_garden_mushrooms.shroomtalked && obj_dw_garden_mushrooms.released_foxes) {
				npc_floradinn.marker.sprite_index = spr_floradin_up;
				scr_speaker("no_name");
				msgsetloc(0, "* (Konch^1, konch...)/", "obj_dw_garden_mushrooms_slash_Other_10_gml_107_0");
				msgnextloc("* That was delicious~&But only one delicious~/", "obj_dw_garden_mushrooms_slash_Other_10_gml_108_0");
				msgnextloc("* It would be wonderlicious~&If you could get two at once~/", "obj_dw_garden_mushrooms_slash_Other_10_gml_109_0");
				msgnextloc("* Kee kee..^1. what are those foxes? Pick them up and move them away...!/%", "obj_dw_garden_mushrooms_slash_Other_10_gml_144_0");
				scr_msgno_func(1, function() {
					npc_floradinn.marker.sprite_index = spr_enemy_floradin;
				});
			} else {
				with (obj_dw_garden_mushrooms)
					shroomtalked = 1;

				scr_speaker("no_name");
				msgsetloc(0, "* Kon-gratulations^1!&You gave me one mushroom!/", "obj_dw_garden_mushrooms_slash_Other_10_gml_117_0");
				msgnextloc("* Now^1, kon-fidentially..^1.&I'll tell you how to open the way.../", "obj_dw_garden_mushrooms_slash_Other_10_gml_118_0");
				msgnextloc("* You must give me two mushrooms~&Two mushrooms~&Kee kee kee./%", "obj_dw_garden_mushrooms_slash_Other_10_gml_119_0");
			}
		} else if (!obj_dw_garden_mushrooms.released_foxes) {
			if (arg0) {
				scr_speaker("no_name");
				msgsetloc(0, "* I know~&I know~/", "obj_dw_garden_mushrooms_slash_Other_10_gml_130_0");
				msgnextloc("* \\M1(Swishes my big fluffy $$$$-ing tail around the room like a broom)/", "obj_dw_garden_mushrooms_slash_Other_10_gml_131_0");
				msgnextloc("* If you can just find me a mushroom..^1. no^1, two.&Kee kee./%", "obj_dw_garden_mushrooms_slash_Other_10_gml_132_0");
			} else {
				scr_speaker("no_name");
				msgsetloc(0, "* Kon-gratulations^1!&The way is blocked.../", "obj_dw_garden_mushrooms_slash_Other_10_gml_135_0");
				msgnextloc("* But^1, I know how to open it~&Yes^1, I know how to open it~/", "obj_dw_garden_mushrooms_slash_Other_10_gml_136_0");
				msgnextloc("* \\M1(Swishes my big fluffy $$$$-ing tail)/", "obj_dw_garden_mushrooms_slash_Other_10_gml_137_0");
				msgnextloc("* If you can just find me a mushroom..^1.&Kee kee./%", "obj_dw_garden_mushrooms_slash_Other_10_gml_138_0");
			}
		} else {
			scr_speaker("floradinn");
			msgsetloc(0, "* Kee kee..^1. what are those foxes? Pick them up and move them away...!/%", "obj_dw_garden_mushrooms_slash_Other_10_gml_144_0");
		}
	}
});
