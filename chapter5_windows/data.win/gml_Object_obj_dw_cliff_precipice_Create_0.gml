con = 0;
timer = 0;
init = 0;
siner = 0;
roomphase = 0;
slidecon = 0;
turnofflayers("CUT");
turnofflayers("NPC");
turnofflayers("DEBUG");
fallcon = 0;
scarecon = 0;
scaretimer = 0;
falltimer = 0;
scarebubble = -4;
slidetimer = 0;
scarecrow = scr_makenpc_fromasset(findsprite(spr_scarecrow_idle_farmer, "NPCs", #FF9999));
scarecrow.marker.image_blend = c_white;
tempfarmer = scr_makenpc_fromasset(findsprite(spr_scarecrow_idle_farmer, "NPCs", #A03BBC));
tempfarmer.marker.image_blend = c_white;
enemysign = scr_makenpc_fromasset(findsprite(spr_dw_scarecrow_enemy_sign, "NPCs"));
npc_umbrella = -4;

if (global.plot >= 400) {
	npc_umbrella = scr_makenpc_fromasset(findsprite(spr_npc_umbrellayokai, "NPCs"));
	npc_umbrella.marker.image_index = 1;
	scr_setnpclogic(npc_umbrella, {
		animspeed: 0
	}, function(arg0) {
		scr_speaker("no_name");
		msgsetloc(0, "* Going up?/", "obj_dw_cliff_precipice_slash_Create_0_gml_93_0_b");
		global.choicemsg[0] = stringsetloc("Yes", "obj_dw_cliff_precipice_slash_Create_0_gml_95_0_b");
		global.choicemsg[1] = stringsetloc("No", "obj_dw_cliff_precipice_slash_Create_0_gml_96_0_b");
		msgnext("\\C2 ");
		return 1;
	}, function() {
		if (global.choice == 0) {
			with (obj_cliff_crater) {
				con = 11;
				umbrella = obj_dw_cliff_precipice.npc_umbrella.marker;
			}

			with (obj_talkbubble)
				instance_destroy();

			return -2;
		}
	});
}

var makeGrass = true;
layer_set_visible("grassSpawner", false);

if (makeGrass) {
	var gs = findspriteinfo_all(6500, "grassSpawner");

	for (var i = 0; i < array_length(gs); i++) {
		for (var j = 0; j < (gs[i].image_xscale / 40); j++) {
			for (var k = 0; k < (gs[i].image_yscale / 40); k++) {
				with (instance_create(gs[i].x + (j * 40), gs[i].y + (k * 40), obj_dw_cliffs_tallgrass)) {
					image_xscale = choose(-2, 2);

					if (image_xscale == -2)
						x += 40;

					image_yscale = 2;
					sprite_index = choose(spr_dw_cliffs_tallgrass_nolight, spr_dw_cliffs_tallgrass_nolight2);
				}

				with (instance_create(gs[i].x + (j * 40), gs[i].y + (k * 40) + 20, obj_dw_cliffs_tallgrass)) {
					image_xscale = choose(-2, 2);

					if (image_xscale == -2)
						x += 40;

					image_yscale = 2;
					sprite_index = choose(spr_dw_cliffs_tallgrass_nolight, spr_dw_cliffs_tallgrass_nolight2);
				}
			}
		}
	}
}

scarebub = function(arg0, arg1) {
	if (obj_mainchara.cutscene && !instance_exists(obj_climb_kris))
		exit;

	var loc = -4;

	with (obj_overworld_scarecrow)
		loc = id;

	if (loc == -4)
		return false;

	with (instance_create(loc.x - 80, loc.y - 80, obj_talkbubble)) {
		lifetime = arg1;
		daddy = loc;
		text = arg0;
		siner = 0;
		var memfont = draw_get_font();

		if (global.lang == "ja")
			draw_set_font(fnt_ja_dotumche);
		else
			draw_set_font(fnt_dotumche);

		textwidth = string_width(text);
		locationInit = false;
		textborder = 0;
		stayonscreen = false;

		step_func = function() {
			var y_anchor = -6;
			var y_anchor_source = 54;

			if (global.plot >= 400) {
				y_anchor = 140;
				y_anchor_source = 80;
			}

			var lerpspeed = 0.2;
			var sourcepoint = {
				x: daddy.x + 54,
				y: daddy.y + y_anchor_source
			};
			var pd = point_direction(x, y, sourcepoint.x, sourcepoint.y);
			tx = lerp(tx, sourcepoint.x - lengthdir_x(40, pd), lerpspeed);
			ty = lerp(ty, sourcepoint.y - lengthdir_y(40, pd), lerpspeed);
			var ideal = {
				x: daddy.x - 60,
				y: daddy.y + y_anchor
			};

			if (daddy.facing == 1) {
				ideal = {
					x: daddy.x + 158,
					y: daddy.y + y_anchor
				};
			}

			var screenborder = 20;
			var cx = camerax();
			var cy = cameray();
			ideal.x = clamp(ideal.x, cx + screenborder + (textwidth / 2), (cx + 640) - screenborder - (textwidth / 2));
			ideal.y = clamp(ideal.y, cy + screenborder, (cy + 480) - screenborder);
			x = lerp(x, ideal.x, lerpspeed);
			y = lerp(y, ideal.y, lerpspeed);

			if (locationInit == false) {
				show_debug_message_concat("tx=", tx, "ty=", ty);
				setxy(ideal.x, ideal.y);
				locationInit = true;
				sourcepoint = {
					x: daddy.x + 54,
					y: daddy.y + y_anchor_source
				};
				pd = point_direction(x, y, sourcepoint.x, sourcepoint.y);
				tx = lerp(tx, sourcepoint.x - lengthdir_x(40, pd), 1);
				ty = lerp(ty, sourcepoint.y - lengthdir_y(40, pd), 1);
			}

			var kildborder = 160;
			var trigd = false;

			if (sourcepoint.x > (cx + 640 + kildborder) || sourcepoint.x < (cx - kildborder))
				trigd = true;

			with (obj_climbstarter) {
				if (con != 0)
					trigd = true;
			}

			if (trigd) {
				show_debug_message_concat("kil'd");
				instance_destroy();
			}
		};
	}
};
