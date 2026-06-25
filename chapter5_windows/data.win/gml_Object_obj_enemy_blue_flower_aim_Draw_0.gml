if (draw_me)
	draw_self();

scr_draw_in_box_begin();
d3d_set_fog(true, c_gray, 0, 1000);
draw_self();
d3d_set_fog(false, c_gray, 0, 1000);
scr_draw_in_box_end();
