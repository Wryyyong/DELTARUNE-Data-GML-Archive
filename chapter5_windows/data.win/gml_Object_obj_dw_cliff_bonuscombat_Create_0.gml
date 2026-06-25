layer_set_visible("NPCs", 0);
con = 0;
timer = 0;
init = 0;
windcontroller = scr_setup_wind(-1, 180);
windcontroller.strength = 2;
windcon = 0;
lastamnt = 0;
struggler_state = 0;
struggler_timer = 0;
npc_struggler = -4;

if (scr_flag_get_ext(1731, 17) == 0) {
	npc_struggler = scr_makenpc_fromasset(findsprite(spr_npc_windstruggler_walk));
	npc_struggler.issolid = false;

	with (npc_struggler)
		scr_platswap_init(self, 1);

	with (npc_struggler.marker) {
		scr_plat_make_pauseable();

		on_act = function() {
			snd_stop(snd_plat_act_select);
			snd_play(snd_error);
		};

		scr_configure_platmode_act(on_act, "none", stringsetloc("Windstruggler", "obj_dw_cliff_bonuscombat_slash_Create_0_gml_35_0"), stringsetloc("Can't be helped.", "obj_dw_cliff_bonuscombat_slash_Create_0_gml_36_0"));
	}
}
