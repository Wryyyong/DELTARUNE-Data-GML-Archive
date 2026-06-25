owner = -4;
xoffset = 0;
yoffset = 0;
stick = false;
hang_xoffset = 0;
hang_yoffset = 0;
dog = false;
has_shrub = false;
init = false;
ralsei_hanging = false;
newx = 0;
newy = 0;
shrub = -4;
engaged = false;
causes_splat = false;
ralsei_ready = false;

ralseihook = function() {
	engaged = true;
	scr_plat_ralsei_attach(self, hang_xoffset, hang_yoffset);
};

doghook = function() {
	engaged = true;
	var dog = instance_create(x + hang_xoffset, (y + hang_yoffset) - 200, obj_dog_hanging);
	dog.turn_into_platform(self, hang_xoffset, hang_yoffset);
	scr_set_platmode_act_active(false);
	scr_plat_ralsei_attach(self, hang_xoffset, hang_yoffset);

	with (obj_plat_follower) {
		if (name == "ralsei")
			act_busy = true;
	}
};

susieblast = function() {
	if (instance_exists(shrub)) {
		scr_plat_susie_attack_fast(self, true);
		exit;
	}

	if (engaged) {
		with (obj_plat_follower) {
			if (name == "ralsei" && is_platform_mode == 3)
				scr_plat_susie_attack_fast(other, true);
		}
	}
};

can_cut_down = true;
active = true;
menu_name = "";
menu_desc = stringsetloc("If it hooks, I can hang!", "obj_ralsei_hook_slash_Create_0_gml_59_0");
menu_name_su = stringsetloc("Ralsei Fall", "obj_ralsei_hook_slash_Create_0_gml_60_0");
menu_desc_su = stringsetloc("I'll cut down Ralsei.", "obj_ralsei_hook_slash_Create_0_gml_61_0");
_act = -4;
_actsu = -4;
