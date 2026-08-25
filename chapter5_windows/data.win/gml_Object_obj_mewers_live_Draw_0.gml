timer++;
draw_sprite_ext(scr_84_get_sprite("spr_pink_mewers_live_dim"), 0, x, y + sin(timer * 0.1), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
draw_sprite_ext(scr_84_get_sprite("spr_pink_mewers_live"), 0, x, y + sin(timer * 0.1), image_xscale, image_yscale, image_angle, image_blend, 0.6 + (sin(timer * 0.12) * 0.5));
