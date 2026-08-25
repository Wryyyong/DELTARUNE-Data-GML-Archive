if (!_is_open)
	exit;

draw_set_color(c_black);
d_rectangle(x, y, x + 124, y + 107, false);
draw_set_color(c_white);
scr_draw_set_mask(true);
d_rectangle(x, y, x + 124, y + 107, false);
scr_draw_in_mask_begin();
draw_sprite_ext(_duck_sprite, 6, x, y, 2, 2, 0, c_white, 1);
_queen_index += _queen_anim;
draw_sprite_ext(_queen_sprite, _queen_index, x + 64, y - 6, 2, 2, 0, c_white, 1);
scr_draw_in_mask_end();
