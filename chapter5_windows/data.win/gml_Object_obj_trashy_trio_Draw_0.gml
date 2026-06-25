scr_enemy_drawhurt_generic();
scr_enemy_drawidle_generic(image_speed);

if (back) {
	var _a = back / 15;
	draw_sprite_ext(spr_checkers_milk, 0, (x - 100) + shakex, (y - 60) + 80, 2, 2, 0, image_blend, _a);
	draw_sprite_ext(spr_checkers_milk, 0, (x - 100) + shakex, y - 60, 2, 2, 0, image_blend, _a);
	draw_sprite_ext(spr_checkers_milk, 0, (x - 100) + shakex, y - 60 - 80, 2, 2, 0, image_blend, _a);
	_a = max(back - 15, 0) / 15;
	d3d_set_fog(true, c_white, 0, 1);
	draw_sprite_ext(spr_checkers_milk, 0, (x - 100) + shakex, (y - 60) + 80, 2, 2, 0, image_blend, _a);
	draw_sprite_ext(spr_checkers_milk, 0, (x - 100) + shakex, y - 60, 2, 2, 0, image_blend, _a);
	draw_sprite_ext(spr_checkers_milk, 0, (x - 100) + shakex, y - 60 - 80, 2, 2, 0, image_blend, _a);
	d3d_set_fog(false, c_white, 0, 1);
}

if (becomeflash == 0)
	flash = 0;

becomeflash = 0;
