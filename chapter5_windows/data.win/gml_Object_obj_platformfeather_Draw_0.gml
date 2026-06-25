y = ystart + (sin(current_time * 0.001) * 8);
image_xscale = 2 + (0.1 * sin(current_time * 0.005));
image_yscale = image_xscale;
image_speed = 0.25;
image_alpha = 0.5 + (0.15 * sin(current_time * 0.003));
draw_self();
draw_sprite_ext(spr_dw_feather, current_time, x, (ystart - 4) + (sin((50 + current_time) * 0.001) * 8), 2, 2, 0, c_white, 1);
