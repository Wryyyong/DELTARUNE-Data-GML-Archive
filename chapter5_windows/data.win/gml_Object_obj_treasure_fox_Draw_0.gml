if (evil) {
	x += 40;
	draw_enemyaura(undefined, 0, true);
	x -= 40;
} else {
	if (has_tail)
		draw_sprite_ext(spr_kitsune_tail, 0, bbox_right - 16, bbox_bottom - 12, 2, 2, 0, c_white, 1);

	draw_self();
}
