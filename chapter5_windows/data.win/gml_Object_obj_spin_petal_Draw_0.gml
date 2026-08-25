x = xstart + (sin(rando + (get_timer() / 500000)) * 3);
draw_sprite_ext(sprite_index, image_index, x, y + 4, image_xscale, -image_yscale, image_angle, reflectblend, image_alpha / 3);
draw_self();
