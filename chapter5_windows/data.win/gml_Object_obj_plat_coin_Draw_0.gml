if (is_culled)
	exit;

if (draw_with_outline)
	scr_draw_outline(2, 0, 1);

draw_self();
