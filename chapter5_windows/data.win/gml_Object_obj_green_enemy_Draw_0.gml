scr_enemy_drawhurt_generic();

if (state == 0) {
	fsiner += 1;
	siner += 0.16666666666666666;
	draw_monster_body_part(spr_green_backarm, siner, x, y + (sin(siner * 0.8) * 3));
	draw_monster_body_part(spr_green_body, siner * 0.8, x, y);
	draw_monster_body_part(spr_green_front_arm, siner, x, y + (sin(siner * 0.8) * 3));
	draw_monster_body_part(spr_green_head, siner, x, y + (sin(siner * 0.8) * 2));
}

if (state == 8)
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_xscale, image_blend, image_alpha);

if (becomeflash == 0)
	flash = 0;

becomeflash = 0;
