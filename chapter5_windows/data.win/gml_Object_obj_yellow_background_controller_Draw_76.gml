remy = y;

if (!global.pause_plat)
	y += (sin(sinertimer * 0.1) * 12);

scr_prepare_parallax_draw(parallax_depth, 0.6);
parallax_x = x;
parallax_y = y;
