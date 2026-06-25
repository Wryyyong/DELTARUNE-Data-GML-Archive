layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
cutscenecon = 0;
npc_aqua = -4;
npc_seth = -4;

if (global.plot >= 340)
	cutscenecon = -1;

layer_set_visible("NPCs", 0);
scr_setup_wind(-1, 180);
prevtrackpos = 0;
