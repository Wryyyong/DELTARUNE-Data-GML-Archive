scr_platswap_init();
scr_plat_make_pauseable();
con = 0;
timer = 0;
init = 0;
branch = instance_create(x, y, obj_ralsei_hook);

with (branch) {
	sprite_index = spr_plat_pumpkin_stem;
	depth = other.depth - 1;
	menu_name = stringsetloc("Hook?", "obj_plat_pumpkin_slash_Create_0_gml_16_0");
	menu_desc = stringsetloc("I suppose... I can hang?", "obj_plat_pumpkin_slash_Create_0_gml_17_0");
	owner = other;
	image_xscale = other.image_xscale;
	image_yscale = other.image_yscale;
	hang_xoffset = 14;
	hang_yoffset = 18 * image_yscale;
	can_cut_down = false;
}

alternate_mode = -4;
