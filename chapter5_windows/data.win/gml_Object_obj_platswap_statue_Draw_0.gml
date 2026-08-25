var ys = array_get(scr_platswap_yscale(), 0);

if (ys > 0.5 && can_hit)
	shinealpha += 0.1;
else
	shinealpha -= 0.1;

var palidx = pal_index;

if (!can_hit)
	pal_index = 7;

shinealpha = clamp01(shinealpha);
var xscale = 1.35 + (0.15 * sin(shinetimer * 0.03));
var yscale = 1.35 + (0.15 * cos(shinetimer * 0.015));
draw_sprite_ext(spr_platswap_statue_light, 0, x, y, xscale, yscale, 0, c_lime, shinealpha * ys * (0.5 + (0.15 * sin(shinetimer * 0.02))));
pal_swap_set(pal_sprite, pal_index, 0);
draw_sprite_ext(spr_platswap_statue_top_new, image_index, x, y, image_xscale, 2, 0, image_blend, 1);
pal_swap_reset();
pal_index = palidx;
