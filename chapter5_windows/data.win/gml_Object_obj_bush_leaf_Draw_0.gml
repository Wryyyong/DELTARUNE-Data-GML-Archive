var _size = scr_ease_out(sizer / growtime, 2);
image_xscale = _size * xscale;
image_yscale = _size * yscale;
draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
