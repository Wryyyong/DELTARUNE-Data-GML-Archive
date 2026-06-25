if (idlesprite == spr_seth_adjust_glasses && image_speed == 0)
	siner = scr_approach(siner, 3, 0.25);

if (idlesprite == spr_seth_glasses_shiny && image_speed == 0)
	siner = scr_approach(siner, 7, 0.16666666666666666);

if (idlesprite == spr_seth_point && image_speed == 0)
	siner = scr_approach(siner, 2, 0.16666666666666666);

scr_enemy_drawhurt_generic();

if (custom_draw_example == 0)
	scr_enemy_drawidle_generic(image_speed);

if (becomeflash == 0)
	flash = 0;

becomeflash = 0;
