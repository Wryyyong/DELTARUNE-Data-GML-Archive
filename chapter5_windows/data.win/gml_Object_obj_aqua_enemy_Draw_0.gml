scr_enemy_drawhurt_generic();

if (custom_draw_example == 0)
	scr_enemy_drawidle_generic(image_speed);
else
	draw_monster_body_part(spr_enemy_aqua_act, flattery_id, x, y);

if (becomeflash == 0)
	flash = 0;

becomeflash = 0;
