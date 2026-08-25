siner += 0.08;
_curtains.palette_index = 0.4 + sin(siner);
_cafe_counter.palette_index = 0.4 + sin(siner);
_icecream.palette_index = 0.4 + sin(siner);
pal_swap_set(bg_castle_town_cafe_palette, 0.4 + sin(siner), false);
draw_sprite(bg_dw_castle_cafe, image_index, x, y);
pal_swap_reset();
