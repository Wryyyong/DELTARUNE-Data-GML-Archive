init = 0;
scr_platswap_init();
scr_depth();
image_speed = 0;
scr_darksize();
slashes = 0;
siner = 0;
darker = 0;
enhanced = false;
y_plat = 0;

loafblast = function() {
	scr_plat_susie_attack_fast(self, true, undefined, 60);
};

su_act = scr_configure_platmode_act(loafblast, "su", stringsetloc("Doughbuster", "obj_smalldough_slash_Create_0_gml_21_0"), stringsetloc("Damn circular dough.", "obj_smalldough_slash_Create_0_gml_21_1"));
