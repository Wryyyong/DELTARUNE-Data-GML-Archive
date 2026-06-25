var yscale = scr_platswap_yscale();
image_blend = merge_color(c_black, c_white, 0.7 + (0.3 * yscale[0]));

if (yscale[0] < 0.3)
	image_index = 0;
else if (yscale[0] < 0.6)
	image_index = 1;
else if (yscale[0] < 0.8)
	image_index = 2;
else
	image_index = 3;

draw_self();
