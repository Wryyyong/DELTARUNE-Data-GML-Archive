if (image_alpha <= 0)
	exit;

draw_self();
draw_sprite_ext(spr_tree_fox_print, paw_frame, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
d3d_set_fog(true, c_white, 0, 1);
var ia = image_alpha;
image_alpha = glow_alpha;
draw_self();
draw_sprite_ext(spr_tree_fox_print, paw_frame, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
d3d_set_fog(false, c_black, 0, 0);
image_alpha = ia;
