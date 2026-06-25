chain = instance_create(x + sprite_width, y - sprite_height, obj_ralsei_hook);
chain.menu_name = stringsetloc("Hook", "obj_plat_vinehook_small_slash_Step_0_gml_16_0");
chain.sprite_index = spr_plat_zipline_cart;
chain.owner = id;

with (chain)
	scr_darksize();

spd = 0;
chain.can_cut_down = false;
can_reset = false;
chain_lerp = 0;
last_chain_lerp = 0;
con = 0;
recovering = false;
scr_platswap_init(self, 2);
