layer_set_visible("NPCs", 0);
layer_set_visible("DEBUG_ASSETS", 0);

if (scr_debug())
	scr_setparty(1, 1);

con = 0;
timer = 0;
init = 0;
npc_kaw = -4;
npc_shi_l = -4;

if (global.flag[1454] >= 100) {
	npc_kaw = scr_makenpc_fromasset(findsprite(spr_kakaw_idle, "NPCs"));
	npc_kaw.marker.image_blend = c_white;
	npc_kaw.nyons = 0;
	npc_kaw.eyemarker = -4;
	npc_kaw.autodepth = 0;
	npc_kaw.depth = 1000150;
	npc_kaw.marker.depth = 1000150;
	scr_setnpclogic(npc_kaw, {
		alwaysanimate: true,
		animspeed: 0.25
	}, function(arg0) {
		snd_stop(snd_bird_sad_1);
		snd_stop(snd_bird_sad_2);
		snd_play(choose(snd_bird_sad_1, snd_bird_sad_2), 1, 1 - min(0.2, 0.02 * npc_kaw.nyons));

		with (npc_kaw) {
			if (eyemarker == -4) {
				eyemarker = instance_create(x, y, obj_marker);

				with (obj_castlereflect_manager)
					add_reflection(other.eyemarker);

				with (eyemarker) {
					depth = other.depth - 1;
					x = other.marker.x - 28;
					y = other.marker.y + 28;
					image_xscale = other.marker.image_xscale;
					image_yscale = other.marker.image_yscale;
					sprite_index = spr_kakaw_eye;
					image_speed = 0;
					image_index = 0;

					with (obj_castlereflect_manager)
						add_sprite_offset(8344, 14, 14 - (7 * other.image_yscale));
				}
			} else {
				eyemarker.image_xscale = max(eyemarker.image_xscale - 0.1, -4);
				eyemarker.image_yscale = min(eyemarker.image_yscale + 0.1, 4);

				with (obj_castlereflect_manager)
					add_sprite_offset(8344, 14, 14 - (7 * other.eyemarker.image_yscale));
			}

			nyons++;
		}

		return -1;
	});
	npc_shi_l = scr_makenpc_fromasset(findsprite(spr_scarecrow_taunt, "NPCs"));
	npc_shi_l.marker.image_blend = c_white;
	scr_setnpclogic(npc_shi_l, {
		alwaysanimate: true,
		animspeed: 0.25
	}, function(arg0) {
		scr_speaker("no_name");
		msgsetloc(0, "* Finally got this little chibby./", "obj_dw_fcastle_yellowjail_slash_Create_0_gml_48_0");
		msgnextloc("* Jailed for being too cutes!/%", "obj_dw_fcastle_yellowjail_slash_Create_0_gml_49_0");
	});
}
