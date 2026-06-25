var xx = x;
var yy = y;
x = get_real_x();
y = get_real_y();
y = lerp(y - 140, y, array_get(scr_platswap_yscale(), 0));
image_alpha = array_get(scr_platswap_yscale(), 0);
draw_self();
x = xx;
y = yy;
