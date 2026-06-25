if (alarm[0] == -1)
	instance_destroy();

width = scr_approach(width, width_goal, beam_reduce);
circle_width = scr_approach(circle_width, 0, circle_reduce);
r = scr_approach(r, 0, color_reduce);
g = scr_approach(g, 0, color_reduce * 2.6);
b = scr_approach(b, 0, color_reduce * 10.625);
r = max(r, 128);
g = max(g, 32);
color = make_color_rgb(r, g, b);
