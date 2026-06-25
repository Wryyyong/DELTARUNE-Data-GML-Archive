with (scr_fire_bullet(obj_growtangle.x + (300 * bul_dir), scr_get_box(3) - 6, obj_attack_blue_dancer_bullet, 180, 1.875 * bul_dir, spr_enemy_blue_bullet_dancer, 0, true)) {
	image_xscale = 2;
	image_yscale = 2;
	type = 0;
}

with (scr_fire_bullet(obj_growtangle.x + (337.5 * bul_dir), scr_get_box(3) - 6, obj_attack_blue_dancer_bullet, 180, 1.875 * bul_dir, spr_enemy_blue_bullet_dancer, 0, true)) {
	image_xscale = 2;
	image_yscale = 2;
	type = 1;
}

alarm[3] = 40;
