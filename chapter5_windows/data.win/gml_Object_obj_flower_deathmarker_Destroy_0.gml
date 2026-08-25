with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
	sprite_index = spr_hit_vfx;
	image_speed = 1;
}

with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
	sprite_index = spr_smokepuff;
	image_speed = 2;
}

scr_flower_die(1);

if (sprite_index == spr_enemy_book_flyup)
	snd_play(snd_enemy_defeat_quick);
