draw_self();
d3d_set_fog(true, c_white, 1, 1);
draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, fogdraw);
d3d_set_fog(false, c_white, 0, 0);
fogdraw = scr_approach(fogdraw, 0, 0.2);
