layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
con = 0;
timer = 0;
init = 0;
maxspeed = 3;
scr_setup_wind(-1, -1);

with (obj_plat_windcontroller_new)
	rising_section = true;

struggler_state = 0;
struggler_timer = 0;
npc_struggler = scr_makenpc_fromasset(findsprite(spr_npc_windstruggler_walk));
npc_struggler.issolid = false;
npc_cheese = scr_makenpc_fromasset(findsprite(spr_mazecheese));

with (npc_cheese)
	scr_platswap_init(self, 1);

with (npc_struggler) {
	con = 0;
	scr_platswap_init(self, 1);
}

PROGRESS_FLAG = 1845;
_WINDSTRUGGLER_BIT = 5;
default_description = stringsetloc("Can't be helped.", "obj_dw_cliff_bonuscombat_slash_Create_0_gml_36_0");
cheese_description = stringsetloc("Helping itself to cheese.", "obj_dw_fcastle_top_descent_slash_Create_0_gml_29_0");
