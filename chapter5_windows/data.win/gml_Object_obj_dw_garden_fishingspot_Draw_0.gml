if (worm_fill > 0) {
	draw_set_blend_mode(bm_add);
	draw_sprite_part_ext(spr_kooby_mask, 0, 46 - (46 * worm_fill), 1, 46 * worm_fill, 33, ((npc_worm.x - 6) + 92) - (worm_fill * 92), npc_worm.y - 2, 2, 2, c_yellow, image_alpha);
	draw_set_blend_mode(bm_normal);
}
