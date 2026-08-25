draw_sprite_ext(spr_plat_zipline_rail, 0, x + scr_approach(sprite_width, 0, 20), y, sign(image_xscale) * 2, 2, 0, c_white, 1);
draw_sprite_ext(spr_plat_zipline_rail, 1, (x + sprite_width) - (sign(image_xscale) * 20), y, scr_approach(-image_xscale * 2, 0, 1), 2, 0, c_white, 1);
