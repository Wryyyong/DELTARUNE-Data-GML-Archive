if (visible_is_active && !visible)
	exit;

if (parallax_depth > 0)
	scr_prepare_parallax_draw(parallax_depth, 0.6);

parallax_x = x;
parallax_y = y;
