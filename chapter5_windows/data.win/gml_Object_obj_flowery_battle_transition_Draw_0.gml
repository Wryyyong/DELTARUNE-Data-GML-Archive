var _xoff = (xoffset[hero] * image_xscale) / 2;
var _yoff = (yoffset[hero] * image_yscale) / 2;
draw_sprite_ext(flower[hero], 0, x, y + _yoff, image_xscale * 0.75, image_yscale * 0.75, 0, c_white, 1);
draw_self_offset((-xoff * image_xscale) / 2, (-yoff * image_yscale) / 2);
