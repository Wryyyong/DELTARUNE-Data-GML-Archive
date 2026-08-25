scr_afterimagefast();

with (instance_create_depth(x, y, depth - 1, obj_plat_susieaxe_hbx)) {
	other.hbx = id;
	owner = other.id;
	image_xscale = other.image_xscale;
	image_yscale = other.image_yscale;
	image_angle = other.image_angle;
}

alarm[1] = 4;
