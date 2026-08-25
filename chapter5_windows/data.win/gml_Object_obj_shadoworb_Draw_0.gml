var _rad = scr_wave(15, 20, 1, 0);
draw_set_colour(c_white);
scr_draw_circle_lowres(x, y, _rad + 4, false);
draw_set_colour(c_black);
scr_draw_circle_lowres(x, y, _rad, false);
