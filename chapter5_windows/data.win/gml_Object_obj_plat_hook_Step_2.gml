if (!init) {
	init = true;
	depthbonus = 0;
	hook = instance_create_depth(x, y, depth, obj_ralsei_hook);

	if (dog) {
		with (hook) {
			sprite_index = other.sprite_index;
			image_index = 2;
			image_speed = 0;
			owner = other;
			can_cut_down = false;
			dog = true;
			hang_xoffset = 20;
			hang_yoffset = 22;
			image_xscale = other.image_xscale;
			image_yscale = other.image_yscale;
		}
	} else {
		with (hook) {
			sprite_index = other.sprite_index;
			image_index = 2;
			image_speed = 0;
			menu_name = stringsetloc("Hook", "obj_plat_hook_slash_Step_2_gml_28_0");
			owner = other;
			can_cut_down = other.can_cut_down;
			hang_xoffset = 20;
			hang_yoffset = 22;
			image_xscale = other.image_xscale;
			image_yscale = other.image_yscale;
		}
	}
}

with (hook)
	other.depth = depth + 10;

hook.active = true;
hook.x = x;
hook.y = y;
