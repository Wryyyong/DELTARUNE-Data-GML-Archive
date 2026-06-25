layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
con = 0;
timer = 0;
init = 0;
flavorbonusdialoguer = -4;

if (global.flag[1455] < 29)
	global.flag[1455] = 29;

myinteract = 0;
orange_talks = global.flag[1455] < 30;

orange_interject = function(arg0, arg1 = 0) {
	con = 3;
	make_orange_bubble(arg0, true, arg1);
};

orange_bubble = -4;

make_orange_bubble = function(arg0, arg1 = false, arg2 = 0, arg3 = -4) {
	var target = -4;

	with (obj_orange_puppet) {
		if (image_alpha > 0.1 || arg1) {
			target = self;
			break;
		}
	}

	if (target == -4)
		exit;

	with (orange_bubble)
		instance_destroy();

	orange_bubble = scr_messagebubble(arg0, (target.x + target.textbubble_xoffset) - (arg2 * arg1), target.y + target.textbubble_yoffset, target, -2);
	orange_bubble.depth = 50000;
	orange_bubble.parallax_depth = target.parallax * 0.25;
	orange_bubble.dropColor = merge_color(c_orange, c_black, 0.25);
	orange_bubble.textbubbleColor = merge_color(c_orange, c_white, 0.75);

	if (arg3 != -4) {
		orange_bubble.x = arg3.x;
		orange_bubble.y = arg3.y;
		orange_bubble.tx = arg3.x;
		orange_bubble.ty = arg3.y;
	}
};

npc_mantis_left = -4;
npc_mantis_right = -4;
npc_aqua = -4;
aquatimer = 0;
archercon = 0;
archertimer = 0;
marker_table = scr_marker_fromasset(findsprite(spr_dw_garden_diner_roundtable, "NPCs"));

with (marker_table)
	scr_depth(self);

npc_terakota = -4;
npc_archer = -4;
npc_mantis_left = -4;
npc_mantis_right = -4;
npc_aqua = -4;

if (global.flag[1455] == 100) {
	if (global.flag[677] == 1) {
		npc_terakota = scr_makenpc_fromasset(findsprite(spr_terracotta_walk_down, "NPCs"));
		scr_setnpclogic(npc_terakota, {
			animspeed: 0,
			alwaysanimate: false
		}, function(arg0) {
			scr_speaker("no_name");
			msgsetloc(0, "* FAMILY..^1. STRONG./%", "obj_dw_fcastle_second_diner_slash_Create_0_gml_94_0");
		});
		npc_archer = scr_makenpc_fromasset(findsprite(spr_archer_pot_idle, "NPCs"));
		scr_setnpclogic(npc_archer, {
			animspeed: 0.25,
			alwaysanimate: false
		}, function(arg0) {
			archercon = 1;
			archertimer = 0;
			return -2;
		});
	}

	scr_miniface_init_flowers();
	npc_mantis_left = scr_makenpc_fromasset(findsprite(spr_mantis_idle, "NPCs", c_lime));
	npc_mantis_left.marker.image_blend = c_white;
	scr_setnpclogic(npc_mantis_left, {
		animspeed: 0.25,
		alwaysanimate: true
	}, function(arg0) {
		scr_speaker("no_name");
		msgsetloc(0, "* Lady Aqua^1, practice your spiral dance^1! Spiral dance!/%", "obj_dw_fcastle_second_diner_slash_Create_0_gml_110_0");
	});
	npc_mantis_right = scr_makenpc_fromasset(findsprite(spr_mantis_idle, "NPCs", c_red));
	npc_mantis_right.marker.image_blend = c_white;
	scr_setnpclogic(npc_mantis_right, {
		animspeed: 0.25,
		alwaysanimate: true
	}, function(arg0) {
		scr_speaker("no_name");
		msgsetloc(0, "* Lady Aqua^1, we must make you prim and proper^1! Bring pride to Asgore!/%", "obj_dw_fcastle_second_diner_slash_Create_0_gml_116_0");
	});
	npc_aqua = scr_makenpc_fromasset(findsprite(spr_aqua_sleevewave, "NPCs"));
	scr_setnpclogic(npc_aqua, {
		animspeed: 0.25,
		alwaysanimate: true
	}, function(arg0) {
		scr_speaker("aqua");
		msgsetsubloc(0, "~1* Uuu^1, can I have compound~2eyes!^1? Like human^1,~2like human!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_second_diner_slash_Create_0_gml_121_0");
	});
}
