visible = true;
layer_set_visible("DEBUG_ASSETS", 0);
turnofflayers("DEBUG");
turnofflayers("NPCs");
bushesNPC = scr_makenpc_fromasset(findsprite(spr_pxwhite, "NPCs", #FF6565));
bushesNPC.x = room_width * 2;
bushesNPC.marker.visible = false;
bushesNPC.susie = 0;
bushesNPC.yours = 0;
bushesTrigs = [];

if (global.tempflag[50] == 1) {
	var trigs = findsprite_all(6488, "NPCs", 6645247);

	for (var i = 0; i < array_length(trigs); i++) {
		array_push(bushesTrigs, scr_makenpc_fromasset(trigs[i]));
		bushesTrigs[i].marker.visible = false;
		bushesTrigs[i].issolid = true;
	}
}

con = 0;
timer = 0;
init = 0;

with (obj_border_controller)
	hide_border();
