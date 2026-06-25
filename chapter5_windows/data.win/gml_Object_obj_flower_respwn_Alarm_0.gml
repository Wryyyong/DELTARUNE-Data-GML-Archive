with (instance_create_depth(x, y, depth, obj, _memory)) {
	hp = other.hp;
	extflag = other.extflag;
	x_home = other.x_home;
	y_home = other.y_home;
	__spawner = other.__spawner;
	image_xscale = 1;
	image_yscale = 1;
	scr_lerpvar("image_xscale", image_xscale, 2, 10, 3, "out");
	scr_lerpvar("image_yscale", image_yscale, 2, 10, 3, "out");
}

with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
	sprite_index = spr_smokepuff;
	image_speed = 2;
}

instance_destroy();
