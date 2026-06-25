for (var i = 0; i < bullets; i++) {
	with (instance_create(x, y, obj_orange_glove)) {
		other.bullet[i] = id;
		sprite_index = spr_omega_glove;
		angle = ((360 / other.bullets) * i) + other.offset;
		dist = 0;
		active = false;
		image_xscale = 2;
		image_yscale = 2;
		image_alpha = 0;
		scr_lerpvar("image_alpha", -0.1, 1, 15);
		scr_script_delayed(scr_var, 24, "active", true);
		destroyonhit = false;
		image_angle = angle;
		wall_destroy = 0;
		color = c_red;

		if (i_ex(obj_orange_enemy))
			damage = global.monsterat[obj_orange_enemy.myself] * 5;

		target = 4;
	}

	scr_bullet_inherit(bullet[i]);
}

scr_lerpvar("alpha", 0, 1, 15);
scr_lerpvar("grow", 0.1, 1, 45, -2, "out");
