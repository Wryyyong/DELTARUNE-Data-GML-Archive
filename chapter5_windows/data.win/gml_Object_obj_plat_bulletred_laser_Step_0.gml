if (!init) {
	init = true;

	if (instance_exists(anchor) && stick)
		image_angle = anchor.image_angle + image_angle_offset;

	with (scr_afterimage())
		scr_lerpvar("image_yscale", 0, 10, 4, 3, "out");

	if (friendly) {
		with (instance_create(x, y, obj_plat_hbx)) {
			is_player_hbx = true;
			owner = other.anchor;
			lifetime = 10;
			scr_spritematch(other);
		}
	}
}

if (fancy_visuals && timer > 18) {
	base_yscale = scr_approach(base_yscale, 0, 1);

	if (base_yscale == 0) {
		instance_destroy();
		exit;
	}
}

if (stick)
	mycolor = anchor.mycolor;

timer++;
damage = (!friendly && timer > 6) ? base_damage : 0;
