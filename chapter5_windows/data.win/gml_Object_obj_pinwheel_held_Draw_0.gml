draw_self();
var xx = lengthdir_x(-image_yscale * sprite_get_height(sprite_index), image_angle - 90);
var yy = lengthdir_y(-image_yscale * sprite_get_height(sprite_index), image_angle - 90);
draw_sprite_ext(spr_pinwheel_head, 0, x + xx, y + yy, 2, 2, pinwheel_angle, c_white, 1);
