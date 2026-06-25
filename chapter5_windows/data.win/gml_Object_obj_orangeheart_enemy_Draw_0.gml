siner++;
draw_sprite_ext(sprite_index, 0, x, yloc, 2, 2, 0, c_white, 1);
draw_set_color(c_red);
draw_rectangle(bbox.x1, bbox.y1, bbox.x2, bbox.y2, 1);
draw_set_color(-1);
