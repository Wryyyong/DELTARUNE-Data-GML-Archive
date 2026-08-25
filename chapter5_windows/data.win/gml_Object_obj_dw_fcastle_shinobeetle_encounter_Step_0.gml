if (!init) {
	init = 1;

	if (global.flag[1454] >= 100) {
		with (obj_doorAny) {
			if (doorRoom == room_dw_fcastle_left_wing_floweryscene) {
				doorRoom = room_dw_fcastle_bounce_1;
				doorEntrance = 1;
			}
		}

		with (obj_castlereflect_manager) {
			if (instance_exists(other.npc_shi_l))
				add_reflection(other.npc_shi_l.marker);

			if (instance_exists(other.npc_shino_r))
				add_reflection(other.npc_shino_r.marker);

			add_sprite_offset(4513, 0, -6);
		}
	}

	table_marker = scr_marker_fromasset(findsprite(spr_dw_fcastle_shinobeetle_encounter_table, "NPCs"));

	with (table_marker)
		scr_depth();

	with (obj_castlereflect_manager) {
		add_reflection(other.table_marker);
		add_sprite_offset(2129, 2, 0);
		substitute_sprite(2129, 7942);
	}

	with (obj_custom_interactable_solid) {
		if (extflag == "table") {
			trigger_event = function() {
				scr_speaker("yellow");
				msgsetloc(0, "* Asgore always shares dirts^1, soils^1, and loams with us./", "obj_dw_fcastle_shinobeetle_encounter_slash_Step_0_gml_32_0");
				msgnextloc("* Today..^1. we'll return the favor^1. A garden of finest sand.../", "obj_dw_fcastle_shinobeetle_encounter_slash_Step_0_gml_33_0");
				msgnextloc("* The perfect day-byu for a Cowboy's show./%", "obj_dw_fcastle_shinobeetle_encounter_slash_Step_0_gml_34_0");
				myinteract = 3;
				global.interact = 1;
				mydialoguer = instance_create(0, 0, obj_dialoguer);
			};

			shine = scr_dark_marker(x + 20, y + 20, spr_shine_white);
			shine.image_speed = 0.08;

			with (shine)
				scr_depth(self, 30);
		}
	}
}
